import 'package:clot/features/payment/domain/repository/payment_repository.dart';

class RemoveCardUsecase {
  final PaymentRepository repository;

  RemoveCardUsecase(this.repository);

  Future<void> call(String id) {
    return repository.removeCard(id);
  }
}
