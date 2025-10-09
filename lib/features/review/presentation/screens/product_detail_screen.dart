// import 'package:another_flushbar/flushbar.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:clot/core/app/recources/styles/app_color.dart';
// import 'package:clot/features/home/data/models/product_model.dart';
// import 'package:clot/features/orders/domain/entities/order_entity.dart';
// import 'package:clot/features/orders/presentation/bloc/order_bloc.dart';
// import 'package:clot/features/review/presentation/bloc/review_bloc.dart';
// import 'package:clot/features/review/presentation/widgets/reviews_section.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:go_router/go_router.dart';
// import 'package:overlay_support/overlay_support.dart';

// class ProductDetailScreen extends StatefulWidget {
//   final ProductModel product;
//   const ProductDetailScreen({super.key, required this.product});

//   @override
//   State<ProductDetailScreen> createState() => _ProductDetailScreenState();
// }

// class _ProductDetailScreenState extends State<ProductDetailScreen> {
//   String selectedSize = "M";
//   String selectedColor = "";
//   int count = 1;
//   bool _isFavorite = false;
//   bool _isBottomSheetOpen = false;
//   late final PageController _pageController;
//   int _pageIndex = 0;

//   final User? user = FirebaseAuth.instance.currentUser;

//   @override
//   void initState() {
//     super.initState();
//     final product = widget.product;

//     if (product["sizes"] is List && product["sizes"].isNotEmpty) {
//       selectedSize = product["sizes"].first.toString();
//     }
//     if (product["colors"] is List && product["colors"].isNotEmpty) {
//       selectedColor = product["colors"].first.toString();
//     }

//     _pageController = PageController();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final id = product['id']?.toString();
//       if (id != null && id.isNotEmpty) {
//         context.read<ReviewBloc>().add(SubscribeReviewsEvent(id));
//       }
//     });

//     if (user != null) {
//       FirebaseFirestore.instance
//           .collection('users')
//           .doc(user!.uid)
//           .collection('favorites')
//           .doc(product['id'])
//           .get()
//           .then((doc) {
//             if (mounted) {
//               setState(() => _isFavorite = doc.exists);
//             }
//           });
//     }
//   }

//   void _toggleFavorite() async {
//     if (!mounted) return;

//     setState(() => _isFavorite = !_isFavorite);

//     final message = _isFavorite
//         ? "product_added_to_favorites".tr()
//         : "product_removed_from_favorites".tr();

//     showOverlayNotification(
//       (context) {
//         return Align(
//           alignment: Alignment.topCenter,
//           child: Padding(
//             padding: EdgeInsets.only(top: 30.h),
//             child: Material(
//               color: Colors.transparent,
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
//                 margin: EdgeInsets.symmetric(horizontal: 20),
//                 decoration: BoxDecoration(
//                   color: _isFavorite ? AppColors.grey : AppColors.red,
//                   borderRadius: BorderRadius.circular(15.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.black54,
//                       blurRadius: 8,
//                       offset: Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       message,
//                       style: TextStyle(
//                         color: AppColors.mainWhite,
//                         fontWeight: FontWeight.w700,
//                         fontSize: 16.sp,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//       duration: Duration(seconds: 2),
//       position: NotificationPosition.top,
//     );

//     if (user != null) {
//       final favRef = FirebaseFirestore.instance
//           .collection('users')
//           .doc(user!.uid)
//           .collection('favorites')
//           .doc(widget.product['id']);

//       if (_isFavorite) {
//         await favRef.set(widget.product);
//       } else {
//         await favRef.delete();
//       }
//     }
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final product = widget.product;

//     final images = (product["imageUrls"] is List)
//         ? List<String>.from(product["imageUrls"])
//         : <String>[];

//     final sizes = (product["sizes"] is List)
//         ? List<String>.from(product["sizes"])
//         : <String>["S", "M", "L", "XL"];

//     final colors = (product["colors"] is List)
//         ? List<String>.from(product["colors"])
//         : <String>["Red", "Blue", "Black"];

//     final name = product["name"] ?? tr("unnamed_product");
//     final description =
//         product["description"] ?? tr("no_description_available");
//     final finalPriceNum = (product["finalPrice"] is num)
//         ? product["finalPrice"]
//         : 0;
//     final priceNum = (product["price"] is num)
//         ? product["price"]
//         : finalPriceNum;

//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () => context.pop(),
//           icon: Icon(Icons.arrow_back_ios_new, size: 24.sp),
//         ),
//         centerTitle: true,
//         automaticallyImplyLeading: false,
//         actions: [
//           Padding(
//             padding: EdgeInsets.only(right: 10.w),
//             child: IconButton(
//               icon: Icon(
//                 _isFavorite ? Icons.favorite : Icons.favorite_border,
//                 color: _isFavorite ? Colors.red : Colors.black,
//                 size: 28.sp,
//               ),
//               onPressed: _toggleFavorite,
//             ),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: 15.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (images.isNotEmpty) _imageCarousel(images),
//             SizedBox(height: 15.h),
//             _titleAndPrice(name, priceNum, finalPriceNum),
//             SizedBox(height: 20.h),
//             _selectorTile(
//               title: "size".tr(),
//               valueWidget: Text(
//                 selectedSize,
//                 style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15.sp),
//               ),
//               onTap: () => _showOptionsBottomSheet(
//                 title: "select_size".tr(),
//                 options: sizes,
//                 selected: selectedSize,
//                 onSelect: (val) => setState(() => selectedSize = val),
//               ),
//             ),
//             SizedBox(height: 15.h),
//             _selectorTile(
//               title: "color".tr(),
//               valueWidget: Text(
//                 selectedColor,
//                 style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15.sp),
//               ),
//               onTap: () => _showOptionsBottomSheet(
//                 title: "select_color".tr(),
//                 options: colors,
//                 selected: selectedColor,
//                 onSelect: (val) => setState(() => selectedColor = val),
//               ),
//             ),
//             SizedBox(height: 15.h),
//             _quantitySelector(),
//             SizedBox(height: 20.h),
//             Text(
//               description,
//               style: TextStyle(color: AppColors.darkGrey, fontSize: 15.sp),
//             ),
//             SizedBox(height: 10.h),
//             ReviewsSection(productId: product["id"] ?? ""),
//             SizedBox(height: 30.h),
//             _addToCartButton(finalPriceNum),
//           ],
//         ),
//       ),
//     );
//   }
//   Widget _titleAndPrice(String name, num price, num finalPrice) {
//     return Row(
//       children: [
//         Expanded(
//           child: Text(
//             name,
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22.sp),
//           ),
//         ),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             Text(
//               '\$${finalPrice.toStringAsFixed(2)}',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 20.sp,
//                 color: AppColors.deepPurple,
//               ),
//             ),
//             if (price > finalPrice)
//               Text(
//                 '\$${price.toStringAsFixed(2)}',
//                 style: TextStyle(
//                   decoration: TextDecoration.lineThrough,
//                   fontSize: 15.sp,
//                   color: AppColors.grey,
//                 ),
//               ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _quantitySelector() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 15.w),
//       height: 50.h,
//       decoration: BoxDecoration(
//         color: AppColors.mainGrey,
//         borderRadius: BorderRadius.circular(15.r),
//       ),
//       child: Row(
//         children: [
//           Text(
//             "quantity".tr(),
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 16.sp,
//               letterSpacing: 1,
//             ),
//           ),
//           Spacer(),
//           _counterButton(Icons.remove, () {
//             if (count > 1) setState(() => count--);
//           }),
//           SizedBox(width: 10.w),
//           Text(
//             '$count',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
//           ),
//           SizedBox(width: 10.w),
//           _counterButton(Icons.add, () => setState(() => count++)),
//         ],
//       ),
//     );
//   }

//   Widget _counterButton(IconData icon, VoidCallback onPressed) {
//     return InkWell(
//       onTap: onPressed,
//       child: CircleAvatar(
//         radius: 17.r,
//         backgroundColor: AppColors.deepPurple,
//         child: Icon(icon, color: AppColors.mainWhite, size: 23.sp),
//       ),
//     );
//   }

//   Widget _addToCartButton(num price) {
//     return InkWell(
//       onTap: () async {
//         if (user == null) {
//           if (!mounted) return;
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text("please_login".tr()),
//               backgroundColor: AppColors.red,
//             ),
//           );
//           return;
//         }

//         final orderId = FirebaseFirestore.instance
//             .collection("orders")
//             .doc()
//             .id;
//         final order = OrderEntity(
//           id: orderId,
//           userId: user!.uid,
//           product: ProductModel.fromMap(widget.product, widget.product["id"]),
//           quantity: count,
//           createdAt: DateTime.now(),
//         );

//         context.read<OrderBloc>().add(AddOrderEvent(order));

//         if (!mounted) return;

//         Flushbar(
//           message: "added_to_cart".tr(),
//           messageColor: AppColors.mainWhite,
//           messageSize: 16.sp,
//           icon: Icon(Icons.check_circle, color: AppColors.mainWhite),
//           duration: Duration(seconds: 2),
//           flushbarPosition: FlushbarPosition.TOP,
//           backgroundColor: AppColors.deepPurple,
//           margin: EdgeInsets.all(15),
//           borderRadius: BorderRadius.circular(15),
//           animationDuration: Duration(milliseconds: 1000),
//           forwardAnimationCurve: Curves.easeOutBack,
//           reverseAnimationCurve: Curves.easeInBack,
//           boxShadows: [
//             BoxShadow(
//               color: AppColors.black54,
//               blurRadius: 8,
//               offset: Offset(2, 3),
//             ),
//           ],
//         ).show(context);
//       },
//       child: Container(
//         height: 50.h,
//         decoration: BoxDecoration(
//           color: AppColors.deepPurple,
//           borderRadius: BorderRadius.circular(20.r),
//         ),
//         padding: EdgeInsets.symmetric(horizontal: 20.w),
//         child: Row(
//           children: [
//             Text(
//               '\$${(price * count).toStringAsFixed(2)}',
//               style: TextStyle(
//                 color: AppColors.mainWhite,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16.sp,
//               ),
//             ),
//             Spacer(),
//             Text(
//               "add_to_bag".tr(),
//               style: TextStyle(
//                 color: AppColors.mainWhite,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16.sp,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _selectorTile({
//     required String title,
//     required Widget valueWidget,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 15.w),
//       height: 50.h,
//       decoration: BoxDecoration(
//         color: AppColors.mainGrey,
//         borderRadius: BorderRadius.circular(15.r),
//       ),
//       child: Row(
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 16.sp,
//               letterSpacing: 1,
//             ),
//           ),
//           Spacer(),
//           GestureDetector(
//             onTap: onTap,
//             child: Row(
//               children: [
//                 valueWidget,
//                 SizedBox(width: 10.w),
//                 Icon(Icons.arrow_drop_down, size: 26.sp),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Future<void> _showOptionsBottomSheet<T>({
//     required String title,
//     required List<T> options,
//     required T selected,
//     required Function(T) onSelect,
//   }) async {
//     if (_isBottomSheetOpen) return;
//     _isBottomSheetOpen = true;

//     await showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
//       ),
//       builder: (_) => Padding(
//         padding: EdgeInsets.all(15.w),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: options.map((item) {
//             final isSelected = item == selected;
//             return GestureDetector(
//               onTap: () {
//                 onSelect(item);
//                 Navigator.pop(context);
//               },
//               child: Container(
//                 margin: EdgeInsets.symmetric(vertical: 5.h),
//                 padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
//                 decoration: BoxDecoration(
//                   color: isSelected ? AppColors.deepPurple : AppColors.mainGrey,
//                   borderRadius: BorderRadius.circular(30.r),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       item.toString(),
//                       style: TextStyle(
//                         color: isSelected
//                             ? AppColors.mainWhite
//                             : AppColors.mainBlack,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 15.sp,
//                       ),
//                     ),
//                     if (isSelected)
//                       Icon(
//                         Icons.check,
//                         color: AppColors.mainWhite,
//                         size: 20.sp,
//                       ),
//                   ],
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//       ),
//     );

//     _isBottomSheetOpen = false;
//   }
// }

import 'package:another_flushbar/flushbar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/features/home/data/models/product_model.dart';
import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:clot/features/orders/presentation/bloc/order_bloc.dart';
import 'package:clot/features/review/presentation/bloc/review_bloc.dart';
import 'package:clot/features/review/presentation/widgets/reviews_section.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:overlay_support/overlay_support.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late String selectedSize;
  late String selectedColor;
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

    // Default selected values
    selectedSize = product.sizes.isNotEmpty ? product.sizes.first : "M";
    selectedColor = product.colors.isNotEmpty ? product.colors.first : "";

    _pageController = PageController();

    // Subscribe reviews
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (product.id.isNotEmpty) {
        context.read<ReviewBloc>().add(SubscribeReviewsEvent(product.id));
      }
    });

    // Check favorite status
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

  void _toggleFavorite() async {
    if (!mounted) return;

    setState(() => _isFavorite = !_isFavorite);

    final message = _isFavorite
        ? "product_added_to_favorites".tr()
        : "product_removed_from_favorites".tr();

    showOverlayNotification(
      (context) => Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: EdgeInsets.only(top: 30.h),
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: _isFavorite ? AppColors.grey : AppColors.red,
                borderRadius: BorderRadius.circular(15.r),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black54,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                message,
                style: TextStyle(
                  color: AppColors.mainWhite,
                  fontWeight: FontWeight.w700,
                  fontSize: 16.sp,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
      duration: Duration(seconds: 2),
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
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

   @override
  Widget build(BuildContext context) {
    final product=widget.product;
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image carousel
            SizedBox(
              height: 300,
              child: PageView.builder(
                itemCount: product.imageUrls.length,
                itemBuilder: (context, index) {
                  final imageUrl = product.imageUrls[index];
                  return Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.broken_image)),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                product.name,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "\$${product.finalPrice.toStringAsFixed(2)}",
                style: const TextStyle(
                    fontSize: 20,
                    color: Colors.green,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Text(
                "Product Description",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                product.description ?? "No description available.",
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }



  // =================== WIDGETS ====================

  Widget _imageCarousel(List<String> images) {
    return SizedBox(
      height: 230.h,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (i) => setState(() => _pageIndex = i),
            itemBuilder: (_, index) => ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: CachedNetworkImage(
                imageUrl: images[index],
                width: double.infinity,
                height: 230.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: 10.h,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(images.length, (i) {
                return AnimatedContainer(
                  duration: Duration(milliseconds: 250),
                  margin: EdgeInsets.symmetric(horizontal: 5.w),
                  width: _pageIndex == i ? 18.w : 8.w,
                  height: 10.h,
                  decoration: BoxDecoration(
                    color: _pageIndex == i
                        ? AppColors.mainWhite
                        : AppColors.mainGrey,
                    borderRadius: BorderRadius.circular(10.r),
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
                  fontSize: 15.sp,
                  color: AppColors.grey,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _quantitySelector() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      height: 50.h,
      decoration: BoxDecoration(
        color: AppColors.mainGrey,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        children: [
          Text(
            "quantity".tr(),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
              letterSpacing: 1,
            ),
          ),
          Spacer(),
          _counterButton(Icons.remove, () {
            if (count > 1) setState(() => count--);
          }),
          SizedBox(width: 10.w),
          Text(
            '$count',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
          ),
          SizedBox(width: 10.w),
          _counterButton(Icons.add, () => setState(() => count++)),
        ],
      ),
    );
  }

  Widget _counterButton(IconData icon, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      child: CircleAvatar(
        radius: 17.r,
        backgroundColor: AppColors.deepPurple,
        child: Icon(icon, color: AppColors.mainWhite, size: 23.sp),
      ),
    );
  }

  Widget _selectorTile({
    required String title,
    required Widget valueWidget,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      height: 50.h,
      decoration: BoxDecoration(
        color: AppColors.mainGrey,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
              letterSpacing: 1,
            ),
          ),
          Spacer(),
          GestureDetector(
            onTap: onTap,
            child: Row(
              children: [
                valueWidget,
                SizedBox(width: 10.w),
                Icon(Icons.arrow_drop_down, size: 26.sp),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _addToCartButton(num price) {
    return InkWell(
      onTap: () async {
        if (user == null) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("please_login".tr()),
              backgroundColor: AppColors.red,
            ),
          );
          return;
        }

        final orderId = FirebaseFirestore.instance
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

        if (!mounted) return;

        Flushbar(
          message: "added_to_cart".tr(),
          messageColor: AppColors.mainWhite,
          messageSize: 16.sp,
          icon: Icon(Icons.check_circle, color: AppColors.mainWhite),
          duration: Duration(seconds: 2),
          flushbarPosition: FlushbarPosition.TOP,
          backgroundColor: AppColors.deepPurple,
          margin: EdgeInsets.all(15),
          borderRadius: BorderRadius.circular(15),
          animationDuration: Duration(milliseconds: 500),
        ).show(context);
      },
      child: Container(
        height: 50.h,
        decoration: BoxDecoration(
          color: AppColors.deepPurple,
          borderRadius: BorderRadius.circular(20.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          children: [
            Text(
              '\$${(price * count).toStringAsFixed(2)}',
              style: TextStyle(
                color: AppColors.mainWhite,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
            ),
            Spacer(),
            Text(
              "add_to_bag".tr(),
              style: TextStyle(
                color: AppColors.mainWhite,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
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
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.all(15.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: options.map((item) {
            final isSelected = item == selected;
            return GestureDetector(
              onTap: () {
                onSelect(item);
                Navigator.pop(context);
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 5.h),
                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.deepPurple : AppColors.mainGrey,
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.toString(),
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.mainWhite
                            : AppColors.mainBlack,
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                    ),
                    if (isSelected)
                      Icon(
                        Icons.check,
                        color: AppColors.mainWhite,
                        size: 20.sp,
                      ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );

    _isBottomSheetOpen = false;
  }
}
