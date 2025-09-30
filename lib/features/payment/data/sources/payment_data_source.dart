import 'dart:convert';

import 'package:clot/features/payment/data/models/payment_card_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaymentDataSource {
  static const _key = 'user_payment_card';
  final SharedPreferences preferences;

  PaymentDataSource(this.preferences);

  Future<List<PaymentCardModel>> getCards() async {
    final raw = preferences.getString(_key);
    if (raw == null) return [];

    final List<dynamic> list = json.decode(raw) as List<dynamic>;
    return list
        .map((e) => _fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveCards(List<PaymentCardModel> cards) async {
    final list = cards.map((a) => _toMap(a)).toList();
    await preferences.setString(_key, json.encode(list));
  }

  Map<String, dynamic> _toMap(PaymentCardModel card) => {
        'id': card.id,
        'cardHolder': card.cardHolder,
        'cardNumber': card.cardNumber,
        'expiry': card.expiry,
        'isDefault': card.isDefault,
      };

  PaymentCardModel _fromMap(Map<String, dynamic> json) => PaymentCardModel(
        id: json['id'] as String,
        cardHolder: json['cardHolder'] as String,
        cardNumber: json['cardNumber'] as String,
        expiry: json['expiry'] as String,
        isDefault: json['isDefault'] as bool? ?? false,
      );
}
