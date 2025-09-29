import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String name;
  final String description;
  final int price;
  final int stock;
  final double averageRating;
  final int reviewCount;
  final bool isFlashSale;
  final DateTime createdAt;
  final String categoryId;
  final List<String> images;
  final List<ProductVariant> variants;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.averageRating,
    required this.reviewCount,
    required this.isFlashSale,
    required this.createdAt,
    required this.categoryId,
    required this.images,
    required this.variants,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map, String docId) {
    return ProductModel(
      id: docId,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toInt(),
      stock: (map['stock'] ?? 0).toInt(),
      averageRating: (map['averageRating'] ?? 0).toDouble(),
      reviewCount: (map['reviewCount'] ?? 0).toInt(),
      isFlashSale: map['isFlashSale'] ?? false,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      categoryId: map['categoryId'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      variants: (map['variants'] as List<dynamic>? ?? [])
          .map((e) => ProductVariant.fromMap(e))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
      'isFlashSale': isFlashSale,
      'createdAt': createdAt,
      'categoryId': categoryId,
      'images': images,
      'variants': variants.map((v) => v.toMap()).toList(),
    };
  }
}

class ProductVariant {
  final String color;
  final String size;
  final int extraPrice;

  ProductVariant({
    required this.color,
    required this.size,
    required this.extraPrice,
  });

  factory ProductVariant.fromMap(Map<String, dynamic> map) {
    return ProductVariant(
      color: map['color'] ?? '',
      size: map['size'] ?? '',
      extraPrice: (map['extraPrice'] ?? 0).toInt(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'color': color,
      'size': size,
      'extraPrice': extraPrice,
    };
  }
}
