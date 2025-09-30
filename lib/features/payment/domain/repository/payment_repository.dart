import 'package:clot/features/payment/data/models/payment_card_model.dart';

abstract class PaymentRepository {
  Future<List<PaymentCardModel>> getCards();
  Future<void> addCard(PaymentCardModel card);
  Future<void> removeCard(String id);
  Future<void> setDefaultCard(String id);
}
