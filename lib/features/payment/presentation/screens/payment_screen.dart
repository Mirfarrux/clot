import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/features/payment/presentation/bloc/payment_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PaymentBloc>().add(LoadCards());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "my_payments".tr(),
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.push('/cart');
            },
            icon: Icon(Icons.add_card_rounded, size: 26.sp),
          ),
        ],
      ),
      body: BlocBuilder<PaymentBloc, PaymentState>(
        builder: (context, state) {
          if (state is PaymentLoading || state is PaymentInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PaymentError) {
            return Center(
              child: Text(
                state.message,
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
              ),
            );
          }

          if (state is PaymentLoaded) {
            final cards = state.cards;

            if (cards.isEmpty) {
              return Center(
                child: Text(
                  "no_cards".tr(),
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.all(15.sp),
              itemCount: cards.length,
              itemBuilder: (context, i) {
                final card = cards[i];
                return Card(
                  elevation: 4,
                  margin: EdgeInsets.symmetric(vertical: 10.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          CreditCardWidget(
                            cardNumber: card.cardNumber,
                            expiryDate: card.expiry,
                            cardHolderName: card.cardHolder,
                            cvvCode: '***',
                            showBackView: false,
                            isChipVisible: true,
                            isHolderNameVisible: true,
                            cardBgColor: AppColors.blue,
                            onCreditCardWidgetChange: (_) {},
                          ),
                          Positioned(
                            right: 8.w,
                            top: 8.h,
                            child: PopupMenuButton<String>(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              onSelected: (v) {
                                if (v == 'delete') {
                                  context.read<PaymentBloc>().add(
                                    RemoveCardEvent(card.id),
                                  );
                                }
                              },
                              itemBuilder: (_) => [
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.delete,
                                        color: AppColors.red,
                                        size: 20.sp,
                                      ),
                                      SizedBox(width: 10.w),
                                      Text(
                                        "delete".tr(),
                                        style: TextStyle(fontSize: 15.sp),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
