import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/product_model.dart';

// InventoryProvider manages the state of the product list.
// It extends ChangeNotifier so the UI can listen for updates.
class InventoryProvider with ChangeNotifier {
  late Box<Product> _productBox;
  List<Product> _products = [];

  // Expose the current list of products to the UI.
  List<Product> get products => List.unmodifiable(_products);

  // Derive total products
  int get totalProducts => _products.length;

  // Derive total value of inventory (price * stock)
  double get totalValue {
    return _products.fold(
      0.0,
      (previousValue, product) =>
          previousValue + (product.price * product.stockQuantity),
    );
  }

  // Determine low stock items (e.g., less than 5 items)
  List<Product> get lowStockProducts {
    return _products.where((product) => product.stockQuantity < 5).toList();
  }

  // Initialize Hive box and load initial data
  Future<void> init() async {
    // Open the Hive box where products are stored
    _productBox = await Hive.openBox<Product>('products');
    _loadProducts();
  }

  // Load products from the local Hive database into memory
  void _loadProducts() {
    _products = _productBox.values.toList();
    notifyListeners(); // Tell the UI to rebuild with new data
  }

  // Add a new product to the database
  Future<void> addProduct(Product product) async {
    // Hive automatically gives it a key when we use add(), but we'll use put(id) for easier updating
    await _productBox.put(product.id, product);
    _loadProducts(); // Refresh state
  }

  // Update an existing product
  Future<void> updateProduct(Product product) async {
    await _productBox.put(product.id, product);
    _loadProducts();
  }

  // Delete a product from the database
  Future<void> deleteProduct(String id) async {
    await _productBox.delete(id);
    _loadProducts();
  }

  // Record a sale: subtracts 'quantity' from the product's current stock
  Future<void> recordSale(String id, int quantity) async {
    if (quantity <= 0) {
      throw ArgumentError.value(
        quantity,
        'quantity',
        'must be greater than zero',
      );
    }
    final product = _productBox.get(id);
    if (product != null) {
      if (product.stockQuantity >= quantity) {
        await _productBox.put(
          product.id,
          product.copyWith(stockQuantity: product.stockQuantity - quantity),
        );
        _loadProducts(); // Notify UI that a sale occurred
      } else {
        throw Exception('Not enough stock available');
      }
    } else {
      throw StateError('The selected product no longer exists');
    }
  }
}
