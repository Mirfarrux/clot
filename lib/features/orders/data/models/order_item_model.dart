import 'package:clot/features/home/data/models/product_model.dart';
import 'package:clot/features/orders/domain/entities/order_item_entity.dart';

class OrderItemModel extends OrderItemEntity {
  OrderItemModel({
    required super.product,
    required super.quantity,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      product: ProductModel.fromMap(map["product"], map["product"]["id"]),
      quantity: (map["quantity"] ?? 1) as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "product": (product as ProductModel).toMap(),
      "quantity": quantity,
    };
  }
}
