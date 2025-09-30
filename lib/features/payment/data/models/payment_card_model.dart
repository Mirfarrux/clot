import 'package:clot/features/payment/domain/entities/payment_entity.dart';

class PaymentCardModel extends PaymentEntity {
  const PaymentCardModel({
    required super.id,
    required super.cardHolder,
    required super.cardNumber,
    required super.expiry,
    required super.isDefault,
  });

  factory PaymentCardModel.fromMap(Map<String, dynamic> map, String docId) {
    return PaymentCardModel(
      id: docId,
      cardHolder: map['cardHolder'] as String,
      cardNumber: map['cardNumber'] as String,
      expiry: map['expiry'] as String,
      isDefault: map['isDefault'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cardHolder': cardHolder,
      'cardNumber': cardNumber,
      'expiry': expiry,
      'isDefault': isDefault,
    };
  }
}
