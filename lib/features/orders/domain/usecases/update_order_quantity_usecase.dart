import 'package:clot/features/orders/domain/repository/order_repository.dart';

class UpdateOrderQuantityUsecase {
  final OrderRepository repository;

  UpdateOrderQuantityUsecase({required this.repository});


  Future<void> call(String orderId, int newQuantity) async {
    return await repository.updateOrderQuantity(orderId, newQuantity);
  }
}
