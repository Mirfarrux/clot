import '../../domain/entities/product.dart';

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
    required super.brand,
    required super.colors,
    required super.sizes,
    required super.currency,
    required super.discountPercent,
    required super.isPromo,
    required super.reviewsCount,
  });

  /// Firestore’dan xavfsiz parse qiluvchi constructor
  factory ProductModel.fromMap(Map<String, dynamic> map, String id) {
    double _toDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is int) return value.toDouble();
      if (value is double) return value;
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    int _toInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return ProductModel(
      id: id,
      name: map["name"] ?? "",
      description: map["description"] ?? "",
      imageUrls: List<String>.from(map["imageUrls"] ?? []),
      price: _toDouble(map["price"]),
      finalPrice: _toDouble(map["finalPrice"]),
      rating: _toDouble(map["rating"]),
      categoryId: map["categoryId"] ?? "",
      brand: map["brand"] ?? "",
      colors: List<String>.from(map["colors"] ?? []),
      sizes: List<String>.from(map["sizes"] ?? []),
      currency: map["currency"] ?? "USD",
      discountPercent: _toInt(map["discountPercent"]),
      isPromo: map["isPromo"] ?? false,
      reviewsCount: _toInt(map["reviewsCount"]),
    );
  }

  /// Ma’lumotni Firestore formatida saqlash uchun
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
      "brand": brand,
      "colors": colors,
      "sizes": sizes,
      "currency": currency,
      "discountPercent": discountPercent,
      "isPromo": isPromo,
      "reviewsCount": reviewsCount,
    };
  }
}
