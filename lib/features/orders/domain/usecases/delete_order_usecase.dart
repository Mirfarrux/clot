import 'package:clot/features/orders/domain/repository/order_repository.dart';

class DeleteOrderUsecase {
  final OrderRepository repository;

  DeleteOrderUsecase({required this.repository});


  Future<void> call(String orderId) async {
    if (orderId.isEmpty) {
      throw ArgumentError("Order ID bo‘sh bo‘lishi mumkin emas");
    }
    await repository.deleteOrder(orderId);
  }
}
