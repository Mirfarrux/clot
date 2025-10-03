import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:clot/features/orders/domain/repository/order_repository.dart';

class AddOrderUsecase {
  final OrderRepository repository;

  AddOrderUsecase({required this.repository});

  Future<void> call(OrderEntity order) async {
    return await repository.addOrder(order);
  }
}
