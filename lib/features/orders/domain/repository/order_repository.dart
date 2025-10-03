import 'package:clot/features/orders/domain/entities/order_entity.dart';

abstract class OrderRepository {
  Future<void> addOrder(OrderEntity order);
  Future<void> deleteOrder(String orderId);
  Stream<List<OrderEntity>> getUserOrders(String userId);
  Future<void> updateOrderQuantity(String orderId, int quantity);
}
