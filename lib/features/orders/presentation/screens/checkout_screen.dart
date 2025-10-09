import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/features/address/domain/entities/address_entity.dart';
import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:clot/features/orders/presentation/bloc/order_bloc.dart';
import 'package:clot/features/payment/domain/entities/payment_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final List<Map<String, dynamic>> deliveryOptions = [
    {
      'key': 'taxi_delivery',
      'title': 'taxi_delivery'.tr(),
      'price': 10.0,
      'time': '30-40 min',
    },
    {
      'key': 'courier',
      'title': 'courier'.tr(),
      'price': 5.0,
      'time': '60-90 min',
    },
    {
      'key': 'self_pickup',
      'title': 'self_pickup'.tr(),
      'price': 0.0,
      'time': '0 min',
    },
  ];

  String? selectedAddress;
  String? selectedPayment;
  String? selectedDelivery;

  double getDeliveryCost() {
    if (selectedDelivery == null) return 0;
    final option = deliveryOptions.firstWhere(
      (d) => d['key'] == selectedDelivery,
    );
    return option['price'] as double;
  }

  double _calculateSubtotal(List<OrderEntity> orders) =>
      orders.fold(0, (sum, o) => sum + o.product.finalPrice * o.quantity);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "checkout".tr(),
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 26.sp,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back_ios_new, size: 22.sp),
        ),
      ),
      body: BlocListener<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state is OrderPlacedSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("order_success".tr())));
            context.go('/home');
          }
        },
        child: BlocBuilder<OrderBloc, OrderState>(
          builder: (context, state) {
            if (state is OrdersLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is OrdersLoaded) {
              final orders = state.orders;
              if (orders.isEmpty) {
                return Center(child: Text("no_orders_yet".tr()));
              }

              final subtotal = _calculateSubtotal(orders);
              final deliveryCost = getDeliveryCost();
              const tax = 3.0;
              final total = subtotal + deliveryCost + tax;

              return SingleChildScrollView(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  children: [
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      elevation: 7,
                      child: Padding(
                        padding: EdgeInsets.all(5.sp),
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: orders.length,
                          itemBuilder: (context, index) {
                            final order = orders[index];
                            return ListTile(
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 5.h,
                                horizontal: 10.w,
                              ),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Image.network(
                                  order.product.imageUrls.isNotEmpty
                                      ? order.product.imageUrls.first
                                      : "https://via.placeholder.com/100",
                                  width: 70.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(
                                order.product.name,
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                "${order.quantity} × \$${order.product.finalPrice.toStringAsFixed(2)}",
                                style: TextStyle(fontSize: 13.sp),
                              ),
                              trailing: Text(
                                "\$${(order.product.finalPrice * order.quantity).toStringAsFixed(2)}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15.sp,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 15.h),
                    _optionCard(
                      title: "delivery_method".tr(),
                      subtitle: selectedDelivery != null
                          ? deliveryOptions.firstWhere(
                              (d) => d['key'] == selectedDelivery,
                            )['title']
                          : "select_delivery".tr(),
                      icon: Icons.local_shipping,
                      onTap: () async {
                        final result = await showDialog<String>(
                          context: context,
                          builder: (context) {
                            return SimpleDialog(
                              title: Text(
                                "choose_delivery".tr(),
                                style: TextStyle(fontSize: 18.sp),
                              ),
                              children: deliveryOptions.map((option) {
                                return SimpleDialogOption(
                                  onPressed: () {
                                    Navigator.pop(context, option['key']);
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            option['title'],
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15.sp,
                                            ),
                                          ),
                                          Text(
                                            "${option['time']} | \$${option['price'].toStringAsFixed(2)}",
                                            style: TextStyle(
                                              color: AppColors.darkGrey,
                                              fontSize: 12.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Icon(
                                        selectedDelivery == option['key']
                                            ? Icons.check_circle
                                            : Icons.circle_outlined,
                                        color: selectedDelivery == option['key']
                                            ? AppColors.green
                                            : AppColors.grey,
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        );
                        if (result != null) {
                          setState(() => selectedDelivery = result);
                        }
                      },
                    ),
                    GestureDetector(
                      onTap: () async {
                        final result = await context.push(
                          '/address',
                          extra: {'selectMode': true},
                        );
                        if (result != null && result is AddressEntity) {
                          setState(() => selectedAddress = result.fullAddress);
                        }
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        elevation: 3,
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 15.w,
                            vertical: 5.h,
                          ),
                          leading: CircleAvatar(
                            radius: 25.r,
                            backgroundColor: AppColors.greyLight,
                            child: Icon(
                              Icons.location_on,
                              color: AppColors.deepPurple,
                            ),
                          ),
                          title: Text(
                            "delivery_address".tr(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                            ),
                          ),
                          subtitle: Text(
                            selectedAddress ?? "select_address".tr(),
                            style: TextStyle(
                              color: AppColors.darkGrey,
                              fontSize: 13.sp,
                            ),
                          ),
                          trailing: Icon(Icons.arrow_forward_ios, size: 18.sp),
                        ),
                      ),
                    ),
                    _optionCard(
                      title: "payment_method".tr(),
                      subtitle: selectedPayment ?? "select_payment".tr(),
                      icon: Icons.credit_card,
                      onTap: () async {
                        final result = await context.push(
                          '/payment',
                          extra: {'selectMode': true},
                        );
                        if (result != null) {
                          setState(
                            () => selectedPayment =
                                (result as PaymentEntity).cardHolder,
                          );
                        }
                      },
                    ),
                    SizedBox(height: 15.h),
                    Divider(thickness: 1.h),
                    _summaryRow(
                      "subtotal".tr(),
                      "\$${subtotal.toStringAsFixed(2)}",
                    ),
                    _summaryRow(
                      "delivery_fee".tr(),
                      "\$${deliveryCost.toStringAsFixed(2)}",
                    ),
                    _summaryRow("tax".tr(), "\$${tax.toStringAsFixed(2)}"),
                    Divider(thickness: 1.h),
                    _summaryRow(
                      "total".tr(),
                      "\$${total.toStringAsFixed(2)}",
                      isTotal: true,
                    ),
                    SizedBox(height: 20.h),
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
                          if (selectedAddress == null ||
                              selectedPayment == null ||
                              selectedDelivery == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("please_fill_all_fields".tr()),
                              ),
                            );
                            return;
                          }
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text(
                                  "confirm_order".tr(),
                                  style: TextStyle(fontSize: 18.sp),
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${"delivery_address".tr()}: $selectedAddress",
                                    ),
                                    SizedBox(height: 5.h),
                                    Text(
                                      "${"payment_method".tr()}: $selectedPayment",
                                    ),
                                    SizedBox(height: 5.h),
                                    Text(
                                      "${"delivery_method".tr()}: $selectedDelivery",
                                    ),
                                    SizedBox(height: 5.h),
                                    Text(
                                      "${"total".tr()}: \$${total.toStringAsFixed(2)}",
                                    ),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text(
                                      "cancel".tr(),
                                      style: TextStyle(fontSize: 15.sp),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      context.read<OrderBloc>().add(
                                        PlaceOrder(
                                          userId: FirebaseAuth
                                              .instance
                                              .currentUser!
                                              .uid,
                                          orders: orders,
                                          address: selectedAddress!,
                                          payment: selectedPayment!,
                                          delivery: selectedDelivery!,
                                          total: total,
                                        ),
                                      );
                                      Navigator.pop(context);
                                      context.pop();
                                    },
                                    child: Text(
                                      "confirm".tr(),
                                      style: TextStyle(fontSize: 15.sp),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: Text(
                          "confirm_order".tr(),
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.mainWhite,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              );
            }

            return SizedBox();
          },
        ),
      ),
    );
  }

  Widget _optionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      elevation: 7,
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
        leading: CircleAvatar(
          radius: 25.r,
          backgroundColor: AppColors.mainGrey,
          child: Icon(icon, color: AppColors.deepPurple, size: 22.sp),
        ),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: AppColors.darkGrey, fontSize: 13.sp),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 20.sp),
        onTap: onTap,
      ),
    );
  }

  Widget _summaryRow(String title, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              fontSize: isTotal ? 20.sp : 16.sp,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              fontSize: isTotal ? 20.sp : 16.sp,
            ),
          ),
        ],
      ),
    );
  }
}
