import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/review_bloc.dart';
import '../bloc/review_event.dart';
import '../bloc/review_state.dart';

import 'package:clot/features/home/data/models/product_model.dart';
import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:clot/features/orders/presentation/bloc/order_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String selectedSize = "M";
  String selectedColor = "";
  int count = 1;

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    if (product["sizes"] != null && product["sizes"].isNotEmpty) {
      selectedSize = product["sizes"][0];
    }
    if (product["colors"] != null && product["colors"].isNotEmpty) {
      selectedColor = product["colors"][0];
    }

    // ❗ Ekran ochilganda reviewlarni chaqirish
    context.read<ReviewBloc>().add(GetReviewsEvent(widget.product['id']));
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final images = List<String>.from(product["imageUrls"] ?? []);
    final sizes = List<String>.from(product["sizes"] ?? ["S", "M", "L", "XL"]);
    final colors =
        List<String>.from(product["colors"] ?? ["Red", "Blue", "Black"]);

    return Scaffold(
      appBar: AppBar(
        title: Text(product["name"]),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // === IMAGE SLIDER ===
            if (images.isNotEmpty)
              SizedBox(
                height: 250,
                child: PageView.builder(
                  itemCount: images.length,
                  itemBuilder: (context, index) => ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      images[index],
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 15),

            // === NAME & PRICE ===
            Row(
              children: [
                Expanded(
                  child: Text(
                    product["name"],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                Text(
                  "\$${product["finalPrice"]}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
            if (product["price"] != null &&
                product["finalPrice"] < product["price"]) ...[
              const SizedBox(height: 5),
              Text(
                "\$${product["price"]}",
                style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],

            const SizedBox(height: 20),

            // === SIZE SELECTOR ===
            _selectorTile(
              title: "Size",
              valueWidget: Text(
                selectedSize,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              onTap: () {
                _showOptionsBottomSheet<String>(
                  title: "Select Size",
                  options: sizes,
                  selected: selectedSize,
                  itemBuilder: (item, isSelected) => Text(
                    item,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onSelect: (val) => setState(() => selectedSize = val),
                );
              },
            ),

            const SizedBox(height: 15),

            // === COLOR SELECTOR ===
            _selectorTile(
              title: "Color",
              valueWidget: Text(
                selectedColor,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              onTap: () {
                _showOptionsBottomSheet<String>(
                  title: "Select Color",
                  options: colors,
                  selected: selectedColor,
                  itemBuilder: (item, isSelected) => Text(
                    item,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onSelect: (val) => setState(() => selectedColor = val),
                );
              },
            ),

            const SizedBox(height: 15),

            // === QUANTITY SELECTOR ===
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              height: 45,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Text(
                    'Quantity',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => setState(() => count++),
                    icon: const CircleAvatar(
                      backgroundColor: Colors.deepPurple,
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                  Text(
                    '$count',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    onPressed: () {
                      if (count > 1) setState(() => count--);
                    },
                    icon: const CircleAvatar(
                      backgroundColor: Colors.deepPurple,
                      child: Icon(Icons.remove, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // === DESCRIPTION ===
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                product["description"] ?? "Mahsulot haqida qisqacha ma’lumot...",
                style: const TextStyle(color: Colors.grey),
              ),
            ),

            const SizedBox(height: 20),

            // === REVIEWS SECTION ===
            ReviewsSection(productId: product["id"]),

            const SizedBox(height: 20),

            // === ADD TO BAG ===
            InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Mahsulot tanlandi 🛍"),
                    backgroundColor: Colors.deepPurple,
                  ),
                );
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Text(
                      '\$${(product["finalPrice"] * count).toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      'Add to Bag',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _selectorTile({
    required String title,
    required Widget valueWidget,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      height: 45,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const Spacer(),
          GestureDetector(
            onTap: onTap,
            child: Row(
              children: [
                valueWidget,
                const SizedBox(width: 10),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showOptionsBottomSheet<T>({
    required String title,
    required List<T> options,
    required T selected,
    required Widget Function(T item, bool isSelected) itemBuilder,
    required Function(T) onSelect,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 15),
              ...options.map((item) {
                final isSelected = item == selected;
                return GestureDetector(
                  onTap: () {
                    onSelect(item);
                    Navigator.pop(context);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 20),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.deepPurple
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        itemBuilder(item, isSelected),
                        if (isSelected)
                          const Icon(Icons.check, color: Colors.white),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}

/// === REVIEW SECTION WIDGET ===
class ReviewsSection extends StatefulWidget {
  final String productId;
  const ReviewsSection({super.key, required this.productId});

  @override
  State<ReviewsSection> createState() => _ReviewsSectionState();
}

class _ReviewsSectionState extends State<ReviewsSection> {
  int selectedRating = 0;
  final TextEditingController _reviewController = TextEditingController();

  void _submitReview() {
    if (selectedRating == 0 || _reviewController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⭐ Reyting va sharh kiriting!")),
      );
      return;
    }

    context.read<ReviewBloc>().add(
          AddReviewEvent(
            widget.productId,
            selectedRating,
            _reviewController.text.trim(),
          ),
        );

    _reviewController.clear();
    setState(() {
      selectedRating = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Reviews",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        // Bloc orqali sharhlarni ko‘rsatish
        BlocBuilder<ReviewBloc, ReviewState>(
          builder: (context, state) {
            if (state is ReviewLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ReviewLoaded) {
              if (state.reviews.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    "Hozircha sharh yo‘q.\n⭐ Birinchi bo‘lib siz sharh qoldiring!",
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.reviews.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final review = state.reviews[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepPurple,
                      child: Text(
                        review.rating.toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(review.comment),
                    subtitle: Row(
                      children: List.generate(5, (i) {
                        return Icon(
                          Icons.star,
                          size: 16,
                          color: i < review.rating ? Colors.amber : Colors.grey,
                        );
                      }),
                    ),
                    trailing: Text(review.userName ?? "Anonim"),
                  );
                },
              );
            } else if (state is ReviewError) {
              return Text("Xato: ${state.message}");
            }
            return const SizedBox.shrink();
          },
        ),

        const SizedBox(height: 20),

        // === ADD REVIEW FORM ===
        const Text(
          "Sharh qoldirish",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Row(
          children: List.generate(5, (i) {
            final starIndex = i + 1;
            return IconButton(
              icon: Icon(
                Icons.star,
                color: selectedRating >= starIndex ? Colors.amber : Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  selectedRating = starIndex;
                });
              },
            );
          }),
        ),
        TextField(
          controller: _reviewController,
          decoration: const InputDecoration(
            hintText: "Sharhingizni yozing...",
            border: OutlineInputBorder(),
          ),
          maxLines: 2,
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: _submitReview,
          icon: const Icon(Icons.send),
          label: const Text("Yuborish"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
