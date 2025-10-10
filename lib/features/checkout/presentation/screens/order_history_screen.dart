import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/features/checkout/domain/entities/checkout_entity.dart';
import 'package:clot/features/checkout/presentation/bloc/checkout_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen>
    with SingleTickerProviderStateMixin {
  final user = FirebaseAuth.instance.currentUser;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    if (user != null) {
      context.read<CheckoutBloc>().add(LoadOrderHistory(userId: user!.uid));
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Pending Orders'),
            Tab(text: 'Accepted Orders'),
          ],
        ),
      ),
      body: BlocBuilder<CheckoutBloc, CheckoutState>(
        builder: (context, state) {
          if (state is CheckoutLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CheckoutHistoryLoaded) {
            final pendingOrders = state.orders
                .where((o) => o.status == 'pending')
                .toList();
            final acceptedOrders = state.orders
                .where((o) => o.status == 'accepted')
                .toList();

            return TabBarView(
              controller: _tabController,
              children: [
                pendingOrders.isEmpty
                    ? const Center(child: Text('No pending orders'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(10),
                        itemCount: pendingOrders.length,
                        itemBuilder: (context, index) =>
                            _buildCheckoutCard(pendingOrders[index]),
                      ),

                acceptedOrders.isEmpty
                    ? const Center(child: Text('No accepted orders'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(10),
                        itemCount: acceptedOrders.length,
                        itemBuilder: (context, index) =>
                            _buildCheckoutCard(acceptedOrders[index]),
                      ),
              ],
            );
          }

          if (state is CheckoutFailure) {
            return Center(child: Text(state.error));
          }

          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildCheckoutCard(CheckoutEntity checkout) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.sp)),
      margin: EdgeInsets.symmetric(vertical: 7.h, horizontal: 15.w),
      elevation: 7,
      child: Padding(
        padding: EdgeInsets.all(10.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order ID: ${checkout.id}',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10.h),
            ...checkout.orders.map(
              (order) => Padding(
                padding: EdgeInsets.symmetric(vertical: 5.h),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.sp),
                      child: Image.network(
                        order.product.imageUrls.isNotEmpty
                            ? order.product.imageUrls.first
                            : "https://via.placeholder.com/80",
                        width: 75.w,
                        height: 75.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.product.name,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text('Quantity: ${order.quantity}'),
                          Text(
                            'Price: \$${order.product.finalPrice.toStringAsFixed(2)}',
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '\$${(order.product.finalPrice * order.quantity).toStringAsFixed(2)}',
                      style: TextStyle(
                        color: AppColors.deepPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(),
            Text('Delivery: ${checkout.delivery}'),
            Text('Payment: ${checkout.payment}'),
            Text('Address: ${checkout.address}'),
            SizedBox(height: 5.h),
            Text(
              'Total: \$${checkout.total.toStringAsFixed(2)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.deepPurple,
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              'Date: ${DateFormat('dd MMM yyyy, HH:mm').format(checkout.createdAt)}',
              style: TextStyle(color: AppColors.grey),
            ),
            SizedBox(height: 10.h),
            if (checkout.status == 'pending')
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  onPressed: () => _showPendingDialog(checkout),
                  child: const Text('Pending'),
                ),
              )
            else
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 5.h,
                    horizontal: 10.w,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: const Text(
                    'Accepted',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showPendingDialog(CheckoutEntity checkout) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Buyurtmani qabul qilasizmi?'),
        content: const Text('Siz bu buyurtmani qabul qilmoqchimisiz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<CheckoutBloc>().add(
                UpdateOrderStatus(checkout.id, 'accepted'),
              );
            },
            child: const Text('Ha'),
          ),
        ],
      ),
    );
  }
}
