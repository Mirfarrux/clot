import 'package:clot/features/payment/data/models/payment_card_model.dart';
import 'package:clot/features/payment/domain/entities/payment_entity.dart';

abstract class PaymentRepository {
  Future<List<PaymentCardModel>> getCards();
  Future<void> addCard(PaymentEntity card);
  Future<void> removeCard(String id);
}
