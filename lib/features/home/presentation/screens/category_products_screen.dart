import 'package:flutter/material.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String categoryId;
  final String categoryName;

  const CategoryProductsScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    // 🔹 Hozircha mock category mahsulotlar
    final mockCategories = [
      {
        "id": "men",
        "name": "Men",
        "image": "https://img.icons8.com/fluency/96/user-male.png",
      },
      {
        "id": "women",
        "name": "Women",
        "image": "https://img.icons8.com/fluency/96/user-female.png",
      },
      {
        "id": "shoes",
        "name": "Shoes",
        "image": "https://img.icons8.com/fluency/96/trainers.png",
      },
      {
        "id": "electronics",
        "name": "Electronics",
        "image": "https://img.icons8.com/fluency/96/laptop.png",
      },
    ];

    // Faqat bosilgan categoryId ga tegishlilarni filter qilib olamiz
    final filteredProducts =
        mockCategories.where((cat) => cat["id"] == categoryId).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: filteredProducts.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          final product = filteredProducts[index];
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.grey[100],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(15)),
                  child: Image.network(
                    product["image"]!,
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  product["name"]!,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
