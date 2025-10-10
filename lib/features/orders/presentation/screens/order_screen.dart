import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/features/orders/presentation/bloc/order_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<OrderBloc>().add(LoadOrders(user.uid));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "orders".tr(),
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 24.sp,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        actions: [
          BlocBuilder<OrderBloc, OrderState>(
            builder: (context, state) {
              int orderCount = 0;
              if (state is OrdersLoaded) {
                orderCount = state.orders.length;
              }

              return Stack(
                children: [
                  IconButton(
                    onPressed: () => context.push('/history'),
                    icon: Icon(Icons.history_outlined),
                  ),
                  if (orderCount > 0)
                    Positioned(
                      right: 4,
                      top: 4,
                      child: Container(
                        padding: EdgeInsets.all(2.sp),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: BoxConstraints(
                          minWidth: 16.w,
                          minHeight: 16.h,
                        ),
                        child: Center(
                          child: Text(
                            orderCount.toString(),
                            style: TextStyle(
                              color: AppColors.mainWhite,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<OrderBloc, OrderState>(
        builder: (context, state) {
          if (state is OrdersLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is OrdersLoaded) {
            if (state.orders.isEmpty) {
              return Center(
                child: Text(
                  "no_orders_yet".tr(),
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.grey,
                  ),
                ),
              );
            }
            final subtotal = state.orders.fold<double>(
              0,
              (sum, order) => sum + order.product.finalPrice * order.quantity,
            );
            const shippingCost = 5.0;
            final total = subtotal + shippingCost;

            return Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.all(15.w),
                    itemCount: state.orders.length,
                    separatorBuilder: (_, __) => SizedBox(height: 10.h),
                    itemBuilder: (context, index) {
                      final order = state.orders[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: EdgeInsets.all(7.w),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15.r),
                                child: Image.network(
                                  order.product.imageUrls.isNotEmpty
                                      ? order.product.imageUrls.first
                                      : "https://via.placeholder.com/150",
                                  width: 90.w,
                                  height: 90.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(width: 15.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            order.product.name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16.sp,
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            context.read<OrderBloc>().add(
                                              DeleteOrderEvent(order.id),
                                            );
                                          },
                                          icon: Icon(
                                            Icons.delete_forever,
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "\$${order.product.finalPrice}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 15.sp,
                                            color: AppColors.deepPurple,
                                          ),
                                        ),
                                        Card(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                          ),
                                          elevation: 10,
                                          child: Row(
                                            children: [
                                              IconButton(
                                                icon: Icon(Icons.remove),
                                                onPressed: () {
                                                  if (order.quantity > 1) {
                                                    context.read<OrderBloc>().add(
                                                      UpdateOrderQuantityEvent(
                                                        order.id,
                                                        order.quantity - 1,
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                              Text(
                                                order.quantity.toString(),
                                                style: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              IconButton(
                                                icon: Icon(Icons.add),
                                                onPressed: () {
                                                  context.read<OrderBloc>().add(
                                                    UpdateOrderQuantityEvent(
                                                      order.id,
                                                      order.quantity + 1,
                                                    ),
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                _bottomSummary(total, subtotal, shippingCost, state.orders),
              ],
            );
          }

          if (state is OrdersError) {
            return Center(
              child: Text(
                state.message,
                style: TextStyle(color: AppColors.red, fontSize: 16.sp),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  Widget _bottomSummary(
    double total,
    double subtotal,
    double shippingCost,
    List orders,
  ) {
    return Card(
      elevation: 6,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            summaryRow("items".tr(), "${orders.length} ${'products'.tr()}"),
            summaryRow("subtotal".tr(), "\$${subtotal.toStringAsFixed(2)}"),
            summaryRow("shipping".tr(), "\$${shippingCost.toStringAsFixed(2)}"),
            Divider(thickness: 1, height: 25.h),
            summaryRow(
              "total".tr(),
              "\$${total.toStringAsFixed(2)}",
              isTotal: true,
            ),
            SizedBox(height: 15.h),
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),
                onPressed: () {
                  final state = context.read<OrderBloc>().state;
                  if (state is OrdersLoaded && state.orders.isNotEmpty) {
                    context.push('/checkout');
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('no_orders_yet'.tr())),
                    );
                  }
                },

                child: Text(
                  "checkout".tr(),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.mainWhite,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget summaryRow(String title, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: isTotal ? 18.sp : 15.sp,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18.sp : 15.sp,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: isTotal ? AppColors.deepPurple : AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
