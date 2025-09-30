import 'package:clot/features/payment/domain/entities/payment_entity.dart';
import 'package:clot/features/payment/domain/repository/payment_repository.dart';

class GetCardsUsecase {
  final PaymentRepository repository;

  GetCardsUsecase(this.repository);

  Future<List<PaymentEntity>> call() {
    return repository.getCards();
  }
}
