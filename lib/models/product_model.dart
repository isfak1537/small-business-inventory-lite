import 'package:hive/hive.dart';

// Hive TypeAdapter is needed so Hive knows how to serialize/deserialize the Product object.
// We are doing this manually to avoid complex code generation via build_runner.
// We assign a unique typeId for this class.
class ProductAdapter extends TypeAdapter<Product> {
  @override
  final typeId = 0;

  @override
  Product read(BinaryReader reader) {
    return Product(
      id: reader.read() as String,
      name: reader.read() as String,
      price: reader.read() as double,
      stockQuantity: reader.read() as int,
    );
  }

  @override
  void write(BinaryWriter writer, Product obj) {
    writer.write(obj.id);
    writer.write(obj.name);
    writer.write(obj.price);
    writer.write(obj.stockQuantity);
  }
}

// Data model for a Product in the inventory.
// We keep it simple with just ID, name, price, and stock quantity.
class Product {
  final String id;
  final String name;
  final double price;
  final int stockQuantity;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stockQuantity,
  });

  Product copyWith({
    String? id,
    String? name,
    double? price,
    int? stockQuantity,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stockQuantity: stockQuantity ?? this.stockQuantity,
    );
  }
}
