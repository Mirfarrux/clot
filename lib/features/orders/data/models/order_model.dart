import 'package:clot/features/home/data/models/product_model.dart';
import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel extends OrderEntity {
  OrderModel({
    required super.id,
    required super.userId,
    required super.product,
    required super.quantity,
    required super.createdAt,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map, String id) {
    return OrderModel(
      id: id,
      userId: map["userId"] ?? "",
      product: ProductModel.fromMap(
        map["product"] as Map<String, dynamic>,
        map["product"]["id"] as String,
      ),
      quantity: map["quantity"] ?? 1,
      createdAt: (map["createdAt"] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "userId": userId,
      "product": (product as ProductModel).toMap(),
      "quantity": quantity,
      "createdAt": Timestamp.fromDate(createdAt), 
    };
  }

  factory OrderModel.fromEntity(OrderEntity entity) {
    return OrderModel(
      id: entity.id,
      userId: entity.userId,
      product: entity.product,
      quantity: entity.quantity,
      createdAt: entity.createdAt,
    );
  }
}
