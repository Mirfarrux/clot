import 'package:clot/features/home/domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.imageUrls,
    required super.price,
    required super.finalPrice,
    required super.rating,
    required super.categoryId,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map, String id) {
    return ProductModel(
      id: id,
      name: map["name"] ?? "",
      description: map["description"] ?? "",
      imageUrls: List<String>.from(map["imageUrls"] ?? []),
      price: (map["price"] ?? 0).toDouble(),
      finalPrice: (map["finalPrice"] ?? 0).toDouble(),
      rating: (map["rating"] ?? 0).toDouble(),
      categoryId: map["categoryId"] ?? "",
    );
  }
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "imageUrls": imageUrls,
      "price": price,
      "finalPrice": finalPrice,
      "rating": rating,
      "categoryId": categoryId,
    };
  }
}
