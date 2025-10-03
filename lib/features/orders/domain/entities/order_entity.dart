import 'package:clot/features/orders/domain/entities/order_item_entity.dart';

enum OrderStatus { pending, confirmed, shipped, delivered, cancelled }

class OrderEntity {
  final String id;
  final String userId;
  final List<OrderItemEntity> items;
  final double totalAmount;
  final OrderStatus status;
  final DateTime createdAt;

  OrderEntity({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
  });
}
