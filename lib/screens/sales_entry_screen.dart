import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/inventory_provider.dart';

// SalesEntryScreen provides a straightforward UI to simulate selling a product.
// Doing so deducts the chosen quantity from the inventory via our Provider.
class SalesEntryScreen extends StatefulWidget {
  const SalesEntryScreen({super.key});

  @override
  State<SalesEntryScreen> createState() => _SalesEntryScreenState();
}

class _SalesEntryScreenState extends State<SalesEntryScreen> {
  Product? _selectedProduct;
  final TextEditingController _quantityController = TextEditingController(
    text: '1',
  );

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  void _recordSale() async {
    if (_selectedProduct == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a product')));
      return;
    }

    final quantity = int.tryParse(_quantityController.text);
    if (quantity == null || quantity <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    try {
      // Access the provider and try to record the sale
      await context.read<InventoryProvider>().recordSale(
        _selectedProduct!.id,
        quantity,
      );

      // We check if the widget hasn't been disposed before showing SnackBar
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sale successful! Stock updated.'),
          backgroundColor: Colors.green,
        ),
      );

      // Reset the form
      setState(() {
        _selectedProduct = null;
        _quantityController.text = '1';
      });
    } catch (e) {
      // The provider throws an Exception if we try to sell more stock than we have.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // We watch the inventory to get the latest products list for our dropdown
    final products = context.watch<InventoryProvider>().products;

    return Scaffold(
      appBar: AppBar(title: const Text('Record Sales'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Select Product',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            // Standard Dropdown form field
            DropdownButtonFormField<Product>(
              key: ValueKey(_selectedProduct?.id),
              initialValue: _selectedProduct,
              hint: const Text('Choose a product...'),
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: products.map((product) {
                return DropdownMenuItem(
                  value: product,
                  child: Text(
                    '${product.name} (Qty: ${product.stockQuantity})',
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: (Product? newValue) {
                setState(() {
                  _selectedProduct = newValue;
                });
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Quantity to Deduct',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            // Text input for quantity to deduct
            TextField(
              controller: _quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 32),
            // Action button
            ElevatedButton.icon(
              onPressed: _recordSale,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              icon: const Icon(Icons.point_of_sale),
              label: const Text('Confirm Sale', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
