import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String name;
  final double price;
  final int stock;
  final String? category;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    this.category,
  });

  factory ProductModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return ProductModel(
      id: doc.id,
      name: d['name'] ?? '',
      price: (d['price'] ?? 0).toDouble(),
      stock: (d['stock'] ?? 0) as int,
      category: d['category'],
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'price': price,
    'stock': stock,
    'category': category,
    'updatedAt': FieldValue.serverTimestamp(),
  };

  ProductModel copyWith({
    String? id,
    String? name,
    double? price,
    int? stock,
    String? category,
  }) => ProductModel(
    id: id ?? this.id,
    name: name ?? this.name,
    price: price ?? this.price,
    stock: stock ?? this.stock,
    category: category ?? this.category,
  );
}
