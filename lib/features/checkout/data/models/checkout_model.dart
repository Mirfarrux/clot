import 'package:clot/features/checkout/domain/entities/checkout_entity.dart';
import 'package:clot/features/orders/data/models/order_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CheckoutModel extends CheckoutEntity {
  CheckoutModel({
    required super.id,
    required super.userId,
    required super.orders,
    required super.address,
    required super.payment,
    required super.delivery,
    required super.total,
    required super.status,
    required super.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'orders': orders.map((o) => OrderModel.fromEntity(o).toMap()).toList(),
      'address': address,
      'payment': payment,
      'delivery': delivery,
      'total': total,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory CheckoutModel.fromMap(Map<String, dynamic> map) {
    DateTime createdAt;

    if (map['createdAt'] is Timestamp) {
      createdAt = (map['createdAt'] as Timestamp).toDate();
    } else if (map['createdAt'] is String) {
      createdAt = DateTime.tryParse(map['createdAt']) ?? DateTime.now();
    } else {
      createdAt = DateTime.now();
    }

    return CheckoutModel(
      id: map['id'] ?? "",
      userId: map['userId'] ?? "",
      orders: (map['orders'] as List<dynamic>? ?? []).map((orderMap) {
        final orderId = orderMap['id'] ?? "";
        return OrderModel.fromMap(orderMap as Map<String, dynamic>, orderId);
      }).toList(),
      address: map['address'] ?? "",
      payment: map['payment'] ?? "",
      delivery: map['delivery'] ?? "",
      total: (map['total'] ?? 0).toDouble(),
      status: map['status'] ?? "pending", 
      createdAt: createdAt,
    );
  }

  factory CheckoutModel.fromEntity(CheckoutEntity entity) {
    return CheckoutModel(
      id: entity.id,
      userId: entity.userId,
      orders: entity.orders,
      address: entity.address,
      payment: entity.payment,
      delivery: entity.delivery,
      total: entity.total,
      status: entity.status,
      createdAt: entity.createdAt,
    );
  }
}
