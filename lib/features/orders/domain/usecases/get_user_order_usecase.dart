import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:clot/features/orders/domain/repository/order_repository.dart';

class GetUserOrderUsecase {
  final OrderRepository repository;

  GetUserOrderUsecase({required this.repository});

  Stream<List<OrderEntity>> call(String userId) {
    return repository.getUserOrders(userId);
  }
}
