import 'package:clot/features/orders/domain/entities/order_entity.dart';

class CheckoutEntity {
  final String id;
  final String userId;
  final List<OrderEntity> orders;
  final String address;
  final String payment;
  final String delivery;
  final double total;
  final String? status; 
  final DateTime createdAt;

  CheckoutEntity({
    required this.id,
    required this.userId,
    required this.orders,
    required this.address,
    required this.payment,
    required this.delivery,
    required this.total,
    this.status,
    required this.createdAt,
  });

  CheckoutEntity copyWith({
    String? id,
    String? userId,
    List<OrderEntity>? orders,
    String? address,
    String? payment,
    String? delivery,
    double? total,
    String? status,
    DateTime? createdAt,
  }) {
    return CheckoutEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      orders: orders ?? this.orders,
      address: address ?? this.address,
      payment: payment ?? this.payment,
      delivery: delivery ?? this.delivery,
      total: total ?? this.total,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
