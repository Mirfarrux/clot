import 'package:clot/features/payment/data/models/payment_card_model.dart';
import 'package:clot/features/payment/data/sources/payment_data_source.dart';
import 'package:clot/features/payment/domain/repository/payment_repository.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentDataSource local;

  PaymentRepositoryImpl(this.local);

  @override
  Future<void> addCard(PaymentCardModel card) async {
    final cards = await local.getCards();
    final newCard = card;
    final updated = [
      ...cards.map((e) => e.copyWith(isDefault: false)),
      newCard,
    ];
    await local.saveCards(updated);
  }

  @override
  Future<List<PaymentCardModel>> getCards() {
    return local.getCards();
  }

  @override
  Future<void> removeCard(String id) async {
    final cards = await local.getCards();
    final filtered = cards.where((element) => element.id != id).toList();
    final hasDefault = filtered.any((element) => element.isDefault);
    if (!hasDefault && filtered.isNotEmpty) {
      filtered[0] = filtered[0].copyWith(isDefault: true);
    }
    await local.saveCards(filtered);
  }

  @override
  Future<void> setDefaultCard(String id) async {
    final cards = await local.getCards();
    final updated = cards
        .map((e) => e.copyWith(isDefault: e.id == id))
        .toList();
    await local.saveCards(updated);
  }
}
