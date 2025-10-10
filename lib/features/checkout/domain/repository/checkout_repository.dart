import 'package:clot/features/checkout/domain/entities/checkout_entity.dart';

abstract class CheckoutRepository {
  Future<void> placeOrder(CheckoutEntity order);
  Future<List<CheckoutEntity>> getOrderHistory(String userId);
}
