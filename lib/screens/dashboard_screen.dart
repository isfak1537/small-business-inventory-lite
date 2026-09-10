import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/inventory_provider.dart';

// DashboardScreen shows a summary of the inventory data
// and alerts the user if any item's stock is low (less than 5).
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // We use context.watch to listen to changes in the InventoryProvider.
    // When items are added/sold, this screen automatically updates.
    final inventory = context.watch<InventoryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top section: Summary Cards
            LayoutBuilder(
              builder: (context, constraints) {
                final cards = [
                  _SummaryCard(
                    title: 'Total Products',
                    value: inventory.totalProducts.toString(),
                    icon: Icons.inventory_2,
                    color: Colors.blueAccent,
                  ),
                  _SummaryCard(
                    title: 'Total Value',
                    value: '৳${inventory.totalValue.toStringAsFixed(2)}',
                    icon: Icons.attach_money,
                    color: Colors.green,
                  ),
                ];
                if (constraints.maxWidth < 420) {
                  return Column(
                    children: [
                      cards.first,
                      const SizedBox(height: 12),
                      cards.last,
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: cards.first),
                    const SizedBox(width: 16),
                    Expanded(child: cards.last),
                  ],
                );
              },
            ),
            const SizedBox(height: 32),
            // Middle section: Low Stock Alerts
            Text(
              'Low Stock Alerts',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: inventory.lowStockProducts.isEmpty
                  ? const Center(
                      child: Text('All items are sufficiently stocked.'),
                    )
                  : ListView.builder(
                      itemCount: inventory.lowStockProducts.length,
                      itemBuilder: (context, index) {
                        final product = inventory.lowStockProducts[index];
                        return Card(
                          color:
                              Colors.red[50], // Light red to indicate warning
                          margin: const EdgeInsets.only(bottom: 8.0),
                          child: ListTile(
                            leading: const Icon(
                              Icons.warning,
                              color: Colors.red,
                            ),
                            title: Text(
                              product.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text('ID: ${product.id}'),
                            trailing: Text(
                              'Stock: ${product.stockQuantity}',
                              style: const TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// A reusable custom widget for the summary stats cards to keep the code clean.
class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shadowColor: Colors.indigo.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
        child: Column(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 16),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(title, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
