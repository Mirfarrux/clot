import 'package:cached_network_image/cached_network_image.dart';
import 'package:clot/features/home/data/models/product_model.dart';
import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:clot/features/orders/presentation/bloc/order_bloc.dart';
import 'package:clot/features/review/presentation/bloc/review_bloc.dart';
import 'package:clot/features/review/presentation/widgets/reviews_section.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
  late final PageController _pageController;
  int _pageIndex = 0;

  @override
  void initState() {
    super.initState();
    final product = widget.product;

    if (product["sizes"] != null &&
        product["sizes"] is List &&
        (product["sizes"] as List).isNotEmpty) {
      selectedSize = (product["sizes"] as List).first.toString();
    }
    if (product["colors"] != null &&
        product["colors"] is List &&
        (product["colors"] as List).isNotEmpty) {
      selectedColor = (product["colors"] as List).first.toString();
    }

    _pageController = PageController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final id = product['id']?.toString();
      if (id != null && id.isNotEmpty) {
        context.read<ReviewBloc>().add(SubscribeReviewsEvent(id));
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final images = <String>[];

    if (product["imageUrls"] != null && product["imageUrls"] is List) {
      for (var e in product["imageUrls"] as List) {
        images.add(e.toString());
      }
    }

    final sizes = (product["sizes"] is List)
        ? List<String>.from(product["sizes"])
        : <String>["S", "M", "L", "XL"];

    final colors = (product["colors"] is List)
        ? List<String>.from(product["colors"])
        : <String>["Red", "Blue", "Black"];

    final name = product["name"]?.toString() ?? "Unnamed Product";
    final description =
        product["description"]?.toString() ?? "No description available.";
    final finalPriceNum = (product["finalPrice"] is num)
        ? product["finalPrice"] as num
        : num.tryParse(product["finalPrice"]?.toString() ?? "") ?? 0;
    final priceNum = (product["price"] is num)
        ? product["price"] as num
        : num.tryParse(product["price"]?.toString() ?? "") ?? finalPriceNum;
    final ratingNum = (product["rating"] is num)
        ? (product["rating"] as num).toDouble()
        : double.tryParse(product["rating"]?.toString() ?? "") ?? 0.0;

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (images.isNotEmpty)
              SizedBox(
                height: 260,
                child: Stack(
                  children: [
                    PageView.builder(
                      controller: _pageController,
                      itemCount: images.length,
                      onPageChanged: (idx) => setState(() => _pageIndex = idx),
                      itemBuilder: (context, index) => ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: CachedNetworkImage(
                          imageUrl: images[index],
                          width: double.infinity,
                          height: 260,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: Colors.grey[200],
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: Colors.grey[200],
                            child: const Center(
                              child: Icon(Icons.broken_image),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(images.length, (i) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _pageIndex == i ? 18 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _pageIndex == i
                                  ? Colors.white
                                  : Colors.white54,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                Text(
                  '\$${finalPriceNum.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
            if (priceNum > finalPriceNum) ...[
              const SizedBox(height: 5),
              Text(
                '\$${priceNum.toStringAsFixed(2)}',
                style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
            const SizedBox(height: 20),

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

            _quantitySelector(),

            const SizedBox(height: 20),
            Text(description, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),

            ReviewsSection(productId: product["id"]?.toString() ?? ""),

            SizedBox(height: 50),
            _addToCartButton(finalPriceNum),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _quantitySelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      height: 45,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Text('Quantity', style: TextStyle(fontWeight: FontWeight.bold)),
          const Spacer(),
          InkWell(
            onTap: () => setState(() {
              if (count > 1) count--;
            }),
            child: const CircleAvatar(
              radius: 15,
              backgroundColor: Colors.deepPurple,
              child: Icon(Icons.remove, color: Colors.white, size: 16),
            ),
          ),
          const SizedBox(width: 12),
          Text('$count', style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 12),
          InkWell(
            onTap: () => setState(() => count++),
            child: const CircleAvatar(
              radius: 15,
              backgroundColor: Colors.deepPurple,
              child: Icon(Icons.add, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _addToCartButton(num price) {
    return InkWell(
      // onTap: () {
      //   final user = FirebaseAuth.instance.currentUser;
      //   if (user == null) return;

      //   final orderId = FirebaseFirestore.instance
      //       .collection("orders")
      //       .doc()
      //       .id;

      //   final order = OrderEntity(
      //     id: orderId,
      //     userId: user.uid,
      //     product: ProductModel.fromMap(widget.product, widget.product["id"]),
      //     quantity: count,
      //     createdAt: DateTime.now(),
      //   );

      //   context.read<OrderBloc>().add(AddOrderEvent(order));

      //   if (mounted) {
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       const SnackBar(
      //         content: Text("Mahsulot tanlandi 🛍"),
      //         backgroundColor: Colors.deepPurple,
      //       ),
      //     );
      //   }
      // },

      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Text(
              '\$${(price * count).toStringAsFixed(2)}',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
            ),
            Spacer(),
            Text(
              'Add to Bag',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
            ),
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
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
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
                      vertical: 12,
                      horizontal: 20,
                    ),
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
