import 'package:clot/features/checkout/domain/entities/checkout_entity.dart';
import 'package:clot/features/checkout/domain/repository/checkout_repository.dart';

class PlaceOrder {
  final CheckoutRepository repository;

  PlaceOrder({required this.repository});

  Future<void> call(CheckoutEntity order) async {
    return await repository.placeOrder(order);
  }
}
