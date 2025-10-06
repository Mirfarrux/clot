import 'package:clot/features/orders/data/models/order_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class OrderRemoteDataSource {
  Future<void> addOrder(OrderModel order);
  Future<void> deleteOrder(String orderId);
  Stream<List<OrderModel>> getUserOrders(String userId);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  OrderRemoteDataSourceImpl({required this.firestore, required this.auth});

  @override
  Future<void> addOrder(OrderModel order) async {
    final user = auth.currentUser;
    if (user == null) throw Exception("User login qilmagan");

    await firestore
        .collection("users")
        .doc(user.uid)
        .collection("orders")
        .doc(order.id)
        .set(order.toMap());
  }

  @override
  Future<void> deleteOrder(String orderId) async {
    final user = auth.currentUser;
    if (user == null) throw Exception("User login qilmagan");

    await firestore
        .collection("users")
        .doc(user.uid)
        .collection("orders")
        .doc(orderId)
        .delete();
  }

  @override
  Stream<List<OrderModel>> getUserOrders(String userId) {
    return firestore
        .collection("users")
        .doc(userId)
        .collection("orders")
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => OrderModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Future<void> updateOrderQuantity(String orderId, int quantity) async {
    final user = auth.currentUser;
    if (user == null) throw Exception("User login qilmagan");

    final docRef = firestore
        .collection("users")
        .doc(user.uid)
        .collection("orders")
        .doc(orderId);

    final snapshot = await docRef.get();
    if (!snapshot.exists) throw Exception("Order not found");

    await docRef.update({"quantity": quantity});
  }
}
