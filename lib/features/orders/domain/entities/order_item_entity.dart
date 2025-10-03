import 'package:clot/features/home/domain/entities/product.dart';

class OrderItemEntity {
  final Product product; 
  final int quantity;

  OrderItemEntity({
    required this.product,
    required this.quantity,
  });

  double get subTotal => product.finalPrice * quantity;
}
