import 'package:equatable/equatable.dart';

class ProductVariant extends Equatable {
  final String color;
  final String size;
  final double extraPrice;

  const ProductVariant({
    required this.color,
    required this.size,
    required this.extraPrice,
  });

  @override
  List<Object?> get props => [color, size, extraPrice];
}

class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final double averageRating;
  final int reviewCount;
  final int stock;
  final String categoryId;
  final List<String> images;
  final bool isFlashSale;
  final DateTime createdAt;
  final List<ProductVariant> variants;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.averageRating,
    required this.reviewCount,
    required this.stock,
    required this.categoryId,
    required this.images,
    required this.isFlashSale,
    required this.createdAt,
    required this.variants,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        price,
        averageRating,
        reviewCount,
        stock,
        categoryId,
        images,
        isFlashSale,
        createdAt,
        variants,
      ];
}
