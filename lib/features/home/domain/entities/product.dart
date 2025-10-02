class Product {
  final String id;
  final String name;
  final String description;
  final List<String> imageUrls;
  final double price;
  final double finalPrice;
  final double rating;
  final String categoryId;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrls,
    required this.price,
    required this.finalPrice,
    required this.rating,
    required this.categoryId,
  });
}
