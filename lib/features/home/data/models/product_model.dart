import 'package:clot/features/home/domain/entities/product.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.averageRating,
    required super.reviewCount,
    required super.stock,
    required super.categoryId,
    required super.images,
    required super.isFlashSale,
    required super.createdAt,
    required super.variants,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json, String id) {
    return ProductModel(
      id: id,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      averageRating: (json['averageRating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      stock: json['stock'] ?? 0,
      categoryId: json['categoryId'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      isFlashSale: json['isFlashSale'] ?? false,
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      variants: (json['variants'] as List<dynamic>? ?? []).map((e) {
        return ProductVariant(
          color: e['color'] ?? '',
          size: e['size'] ?? '',
          extraPrice: (e['extraPrice'] ?? 0).toDouble(),
        );
      }).toList(),
    );
  }
}
