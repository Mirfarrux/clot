import 'package:cloud_firestore/cloud_firestore.dart';

class ProductListModel {
  final String id;
  final String categoryId;
  final Timestamp createdAt;
  final String description;
  final Map<String, dynamic> dimensions;
  final String furnitureType;
  final List<String> images;
  final String material;
  final String name;
  final int price;
  final int quantity;

  ProductListModel({
    required this.id,
    required this.categoryId,
    required this.createdAt,
    required this.description,
    required this.dimensions,
    required this.furnitureType,
    required this.images,
    required this.material,
    required this.name,
    required this.price,
    required this.quantity,
  });

  factory ProductListModel.fromMap(Map<String, dynamic> map, String docId) {
    return ProductListModel(
      id: docId,
      categoryId: map['categoryId'] ?? '',
      createdAt: map['createdAt'] ?? Timestamp.now(),
      description: map['description'] ?? '',
      dimensions: Map<String, dynamic>.from(map['dimensions'] ?? {}),
      furnitureType: map['furnitureType'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      material: map['material'] ?? '',
      name: map['name'] ?? '',
      price: (map['price'] ?? 0) is int
          ? map['price']
          : (map['price'] as num).toInt(),
      quantity: (map['quantity'] ?? 0) is int
          ? map['quantity']
          : (map['quantity'] as num).toInt(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'categoryId': categoryId,
      'createdAt': createdAt,
      'description': description,
      'dimensions': dimensions,
      'furnitureType': furnitureType,
      'images': images,
      'material': material,
      'name': name,
      'price': price,
      'quantity': quantity,
    };
  }
}
