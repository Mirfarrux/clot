import 'package:clot/features/payment/domain/entities/payment_entity.dart';
import 'package:clot/features/payment/domain/repository/payment_repository.dart';

class AddCardUsecase {
  final PaymentRepository repository;

  AddCardUsecase(this.repository);

  Future<void> call(PaymentEntity card) {
    return repository.addCard(card);
  }
}
