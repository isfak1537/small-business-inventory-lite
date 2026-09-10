import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:inventory_app/models/product_model.dart';
import 'package:inventory_app/providers/inventory_provider.dart';

void main() {
  test('persists product changes and prevents overselling', () async {
    final storageDirectory = await Directory.systemTemp.createTemp(
      'inventory_test_',
    );
    Hive.init(storageDirectory.path);
    Hive.registerAdapter(ProductAdapter());

    final inventory = InventoryProvider();
    await inventory.init();

    const productId = 'coffee-1';
    await inventory.addProduct(
      Product(id: productId, name: 'Coffee', price: 120, stockQuantity: 5),
    );
    expect(inventory.totalProducts, 1);
    expect(inventory.totalValue, 600);

    await inventory.updateProduct(
      Product(
        id: productId,
        name: 'Coffee Beans',
        price: 150,
        stockQuantity: 5,
      ),
    );
    await inventory.recordSale(productId, 2);
    expect(inventory.products.single.name, 'Coffee Beans');
    expect(inventory.products.single.stockQuantity, 3);
    expect(inventory.totalValue, 450);
    expect(() => inventory.recordSale(productId, 4), throwsException);

    final reloadedInventory = InventoryProvider();
    await reloadedInventory.init();
    expect(reloadedInventory.products.single.stockQuantity, 3);

    await reloadedInventory.deleteProduct(productId);
    expect(reloadedInventory.products, isEmpty);

    await Hive.close();
    await storageDirectory.delete(recursive: true);
  });
}
