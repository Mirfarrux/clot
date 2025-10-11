import 'package:clot/features/checkout/domain/entities/checkout_entity.dart';
import 'package:clot/features/checkout/domain/repository/checkout_repository.dart';

class GetUserOrders {
  final CheckoutRepository repository;

  GetUserOrders({required this.repository});

  Future<List<CheckoutEntity>> call(String userId) async {
    return await repository.getOrderHistory(userId);
  }
}
