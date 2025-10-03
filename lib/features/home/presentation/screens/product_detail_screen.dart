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
  int selectedSize = 0;
  int selectedColor = 0;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final images = List<String>.from(product["imageUrls"]);
    final sizes = product["sizes"] != null
        ? List<String>.from(product["sizes"])
        : ["S", "M", "L", "XL"];
    final colors = product["colors"] != null
        ? List<String>.from(product["colors"])
        : ["Red", "Blue", "Black"];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: PageView.builder(
                itemCount: images.length,
                itemBuilder: (context, index) => Image.network(
                  images[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.favorite_border),
                onPressed: () {},
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "\$${product["finalPrice"]}",
                        style: const TextStyle(
                          fontSize: 24,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (product["finalPrice"] < product["price"])
                        Text(
                          "\$${product["price"]}",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      const Spacer(),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          Text(
                            product["rating"].toString(),
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    product["description"] ?? "No description available.",
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                  const SizedBox(height: 20),

                  Text(
                    "Choose Size",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: List.generate(
                      sizes.length,
                      (index) => ChoiceChip(
                        label: Text(sizes[index]),
                        selected: selectedSize == index,
                        onSelected: (_) => setState(() => selectedSize = index),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text(
                    "Choose Color",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: List.generate(
                      colors.length,
                      (index) => ChoiceChip(
                        label: Text(colors[index]),
                        selected: selectedColor == index,
                        onSelected: (_) =>
                            setState(() => selectedColor = index),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text(
                    "Related Products",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 220,
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection("products")
                          .where("categoryId", isEqualTo: product["categoryId"])
                          .limit(6)
                          .snapshots(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        final docs = snapshot.data!.docs;
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: docs.length,
                          itemBuilder: (context, index) {
                            final data =
                                docs[index].data() as Map<String, dynamic>;
                            if (data["id"] == product["id"]) {
                              return const SizedBox();
                            }
                            return Container(
                              width: 160,
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      data["imageUrls"][0],
                                      height: 120,
                                      width: 160,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    data["name"],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "\$${data["finalPrice"]}",
                                    style: const TextStyle(
                                      color: Colors.green,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.favorite_border),
                label: const Text("Wishlist"),
                onPressed: () {},
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.shopping_cart),
                label: const Text("Add to Cart"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  // final user = FirebaseAuth.instance.currentUser;
                  // if (user == null) return;

                  // final orderId = FirebaseFirestore.instance
                  //     .collection("orders")
                  //     .doc()
                  //     .id;

                  // final order = OrderEntity(
                  //   id: orderId,
                  //   userId: user.uid,
                  //   product: ProductModel.fromMap(
                  //     widget.product,
                  //     widget.product["id"],
                  //   ),
                  //   quantity: 1,
                  //   createdAt: DateTime.now(),
                  // );

                  // context.read<OrderBloc>().add(AddOrderEvent(order));

                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   const SnackBar(content: Text("Added to cart")),
                  // );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
