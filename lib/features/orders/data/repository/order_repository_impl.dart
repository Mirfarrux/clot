import 'package:clot/features/orders/data/models/order_model.dart';
import 'package:clot/features/orders/data/source/order_remote_data_source.dart';
import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:clot/features/orders/domain/repository/order_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;

  OrderRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> addOrder(OrderEntity order) async {
    final model = OrderModel(
      id: order.id,
      userId: order.userId,
      product: order.product,
      quantity: order.quantity,
      createdAt: order.createdAt,
    );
    await remoteDataSource.addOrder(model);
  }

  @override
  Future<void> deleteOrder(String orderId) async {
    if (orderId.isEmpty) throw ArgumentError("OrderId bo‘sh");
    await remoteDataSource.deleteOrder(orderId);
  }

  @override
  Stream<List<OrderEntity>> getUserOrders(String userId) {
    return remoteDataSource.getUserOrders(userId);
  }

  @override
  Future<void> updateOrderQuantity(String orderId, int quantity) async {
    await FirebaseFirestore.instance.collection("orders").doc(orderId).update({
      "quantity": quantity,
    });
  }
}
