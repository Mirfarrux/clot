class Product {
  final String id;
  final String name;
  final String description;
  final List<String> imageUrls;
  final double price;
  final double finalPrice;
  final double rating;
  final String categoryId;
  final String brand;
  final List<String> colors;
  final List<String> sizes;
  final String currency;
  final int discountPercent;
  final bool isPromo;
  final int reviewsCount;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrls,
    required this.price,
    required this.finalPrice,
    required this.rating,
    required this.categoryId,
    required this.brand,
    required this.colors,
    required this.sizes,
    required this.currency,
    required this.discountPercent,
    required this.isPromo,
    required this.reviewsCount,
  });
}
