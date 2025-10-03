import 'package:clot/features/home/domain/entities/product.dart';

class OrderEntity {
  final String id;
  final String userId;
  final Product product;
  final int quantity;
  final DateTime createdAt;

  OrderEntity({
    required this.id,
    required this.userId,
    required this.product,
    required this.quantity,
    required this.createdAt,
  });
}
