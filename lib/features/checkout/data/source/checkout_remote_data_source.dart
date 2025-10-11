import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:clot/features/checkout/data/models/checkout_model.dart';

abstract class CheckoutRemoteDataSource {
  Future<void> placeOrder(CheckoutModel order);
  Future<List<CheckoutModel>> getOrderHistory(String userId);
}

class CheckoutRemoteDataSourceImpl implements CheckoutRemoteDataSource {
  final FirebaseFirestore firestore;

  CheckoutRemoteDataSourceImpl({required this.firestore});

  @override
  Future<void> placeOrder(CheckoutModel order) async {
    await firestore.collection('checkout').doc(order.id).set(order.toMap());
  }

  @override
  Future<List<CheckoutModel>> getOrderHistory(String userId) async {
    final snapshot = await firestore
        .collection('checkout')
        .where('userId', isEqualTo: userId) 
        .get();

    final orders = snapshot.docs
        .map((doc) => CheckoutModel.fromMap(doc.data()))
        .toList();

    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return orders;
  }
}
