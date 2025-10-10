import 'package:another_flushbar/flushbar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:clot/core/app/recources/styles/app_color.dart';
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
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:overlay_support/overlay_support.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  String selectedSize = "M";
  String selectedColor = "";
  int count = 1;
  bool _isFavorite = false;
  bool _isBottomSheetOpen = false;
  late final PageController _pageController;
  int _pageIndex = 0;
  final User? user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    if (product.sizes.isNotEmpty) selectedSize = product.sizes.first;
    if (product.colors.isNotEmpty) selectedColor = product.colors.first;
    _pageController = PageController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ReviewBloc>().add(SubscribeReviewsEvent(product.id));
    });

    if (user != null) {
      FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .collection('favorites')
          .doc(product.id)
          .get()
          .then((doc) {
            if (mounted) setState(() => _isFavorite = doc.exists);
          });
    }
  }

  /// 🔹 Rangni xavfsiz parse qilish uchun funksiya
  Color _parseColor(String colorStr) {
    try {
      if (colorStr.startsWith("#") && colorStr.length == 7) {
        return Color(int.parse(colorStr.replaceAll("#", "0xff")));
      }
    } catch (_) {}
    return Colors.black; // default fallback color
  }

  void _toggleFavorite() async {
    setState(() => _isFavorite = !_isFavorite);

    final message = _isFavorite
        ? "product_added_to_favorites".tr()
        : "product_removed_from_favorites".tr();

    showSimpleNotification(
      Text(
        message,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      background: _isFavorite ? AppColors.deepPurple : AppColors.red,
      position: NotificationPosition.top,
    );

    if (user != null) {
      final favRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .collection('favorites')
          .doc(widget.product.id);

      if (_isFavorite) {
        await favRef.set(widget.product.toMap());
      } else {
        await favRef.delete();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: CircleAvatar(
            backgroundColor: Colors.black.withOpacity(0.5),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => context.pop(),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 15.w),
            child: CircleAvatar(
              backgroundColor: Colors.black.withOpacity(0.5),
              child: IconButton(
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? Colors.redAccent : Colors.white,
                ),
                onPressed: _toggleFavorite,
              ),
            ),
          ),
        ],
      ),
      body: BlocListener<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state is OrderSuccessState) {
            Flushbar(
              message: "added_to_cart".tr(),
              messageColor: Colors.white,
              backgroundColor: AppColors.deepPurple,
              margin: const EdgeInsets.all(15),
              borderRadius: BorderRadius.circular(15),
              duration: const Duration(seconds: 2),
            ).show(context);
          }
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _imageCarousel(product.imageUrls)),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _titleAndPrice(
                      product.name,
                      product.price,
                      product.finalPrice ?? product.price,
                    ),
                    SizedBox(height: 20.h),
                    _selectorTile(
                      title: "Size",
                      valueWidget: Text(selectedSize),
                      onTap: () => _showOptionsBottomSheet(
                        title: "Select Size",
                        options: product.sizes,
                        selected: selectedSize,
                        onSelect: (val) => setState(() => selectedSize = val),
                      ),
                    ),
                    SizedBox(height: 15.h),
                    _selectorTile(
                      title: "Color",
                      valueWidget: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: _parseColor(selectedColor),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                        ),
                      ),
                      onTap: () => _showOptionsBottomSheet(
                        title: "Select Color",
                        options: product.colors,
                        selected: selectedColor,
                        onSelect: (val) => setState(() => selectedColor = val),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    _quantitySelector(),
                    SizedBox(height: 20.h),
                    Text(
                      product.description,
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 15.sp,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 25.h),
                    ReviewsSection(productId: product.id),
                    SizedBox(height: 80.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _addToCartButton(
        product.finalPrice ?? product.price,
      ),
    );
  }

  Widget _imageCarousel(List<String> images) {
    return SizedBox(
      height: 400.h,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (i) => setState(() => _pageIndex = i),
            itemBuilder: (_, i) => Hero(
              tag: widget.product.id,
              child: CachedNetworkImage(
                imageUrl: images[i],
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Positioned(
            bottom: 20.h,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(images.length, (i) {
                final active = i == _pageIndex;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 18 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active ? Colors.white : Colors.white54,
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _titleAndPrice(String name, num price, num finalPrice) {
    return Row(
      children: [
        Expanded(
          child: Text(
            name,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22.sp),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '\$${finalPrice.toStringAsFixed(2)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
                color: AppColors.deepPurple,
              ),
            ),
            if (price > finalPrice)
              Text(
                '\$${price.toStringAsFixed(2)}',
                style: TextStyle(
                  decoration: TextDecoration.lineThrough,
                  fontSize: 14.sp,
                  color: Colors.grey,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _quantitySelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Quantity",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
        ),
        Row(
          children: [
            _counterButton(Icons.remove, () {
              if (count > 1) setState(() => count--);
            }),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Text(
                '$count',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
            ),
            _counterButton(Icons.add, () => setState(() => count++)),
          ],
        ),
      ],
    );
  }

  Widget _counterButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: CircleAvatar(
        radius: 18,
        backgroundColor: AppColors.deepPurple,
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _addToCartButton(num price) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.deepPurple,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          padding: EdgeInsets.symmetric(vertical: 14.h),
        ),
        onPressed: () {
          if (user == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Please login to continue")),
            );
            return;
          }

          final orderId = FirebaseFirestore.instance
              .collection("users")
              .doc(user!.uid)
              .collection("orders")
              .doc()
              .id;

          final order = OrderEntity(
            id: orderId,
            userId: user!.uid,
            product: widget.product,
            quantity: count,
            createdAt: DateTime.now(),
          );
          context.read<OrderBloc>().add(AddOrderEvent(order));
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "\$${(price * count).toStringAsFixed(2)}",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Text(
              "Add to Bag",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showOptionsBottomSheet<T>({
    required String title,
    required List<T> options,
    required T selected,
    required Function(T) onSelect,
  }) async {
    if (_isBottomSheetOpen) return;
    _isBottomSheetOpen = true;

    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
              ),
              SizedBox(height: 10.h),
              ...options.map((item) {
                final isSelected = item == selected;
                return GestureDetector(
                  onTap: () {
                    onSelect(item);
                    Navigator.pop(context);
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 5.h),
                    padding: EdgeInsets.symmetric(
                      vertical: 12.h,
                      horizontal: 15.w,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.deepPurple
                          : Colors.grey[100],
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.toString(),
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (isSelected)
                          const Icon(Icons.check, color: Colors.white),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );

    _isBottomSheetOpen = false;
  }

  Widget _selectorTile({
    required String title,
    required Widget valueWidget,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                valueWidget,
                const SizedBox(width: 8),
                const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
