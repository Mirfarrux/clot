class ProductModel {
  final String id;
  final String categoryId;
  final String name;
  final List<String> images;
  final String size;
  final String color;
  final int quantity;
  final double price;
  final double? oldPrice;

  ProductModel({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.images,
    required this.size,
    required this.color,
    required this.quantity,
    required this.price,
    this.oldPrice,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'categoryId': categoryId,
      'name': name,
      'images': images,
      'size': size,
      'color': color,
      'quantity': quantity,
      'price': price,
      'oldPrice': oldPrice,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map, String docId) {
    return ProductModel(
      id: docId,
      categoryId: map['categoryId'] ?? '',
      name: map['name'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      size: map['size'] ?? '',
      color: map['color'] ?? '',
      quantity: (map['quantity'] ?? 0) is int
          ? map['quantity']
          : (map['quantity'] as num).toInt(),
      price: (map['price'] ?? 0.0) is double
          ? map['price']
          : (map['price'] as num).toDouble(),
      oldPrice: map['oldPrice'] != null
          ? (map['oldPrice'] as num).toDouble()
          : null,
    );
  }
}
