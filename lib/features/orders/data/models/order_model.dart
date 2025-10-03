import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'order_item_model.dart';

class OrderModel extends OrderEntity {
  OrderModel({
    required super.id,
    required super.userId,
    required super.items,
    required super.totalAmount,
    required super.status,
    required super.createdAt,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map, String id) {
    return OrderModel(
      id: id,
      userId: map["userId"] ?? "",
      items: (map["items"] as List<dynamic>? ?? [])
          .map((e) => OrderItemModel.fromMap(e))
          .toList(),
      totalAmount: (map["totalAmount"] ?? 0).toDouble(),
      status: _mapStatus(map["status"] as String?),
      createdAt: (map["createdAt"] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "userId": userId,
      "items": items.map((e) => (e as OrderItemModel).toMap()).toList(),
      "totalAmount": totalAmount,
      "status": status.name,
      "createdAt": Timestamp.fromDate(createdAt),
    };
  }

  static OrderStatus _mapStatus(String? status) {
    switch (status) {
      case "confirmed":
        return OrderStatus.confirmed;
      case "shipped":
        return OrderStatus.shipped;
      case "delivered":
        return OrderStatus.delivered;
      case "cancelled":
        return OrderStatus.cancelled;
      default:
        return OrderStatus.pending;
    }
  }
}
