class PaymentCardModel {
  final String id;
  final String cardHolder;
  final String cardNumber;
  final String expiry;
  final bool isDefault;

  PaymentCardModel({
    required this.id,
    required this.cardHolder,
    required this.cardNumber,
    required this.expiry,
    required this.isDefault,
  });

  PaymentCardModel copyWith({
    String? id,
    String? cardHolder,
    String? cardNumber,
    String? expiry,
    bool? isDefault,
  }) {
    return PaymentCardModel(
      id: id ?? this.id,
      cardHolder: cardHolder ?? this.cardHolder,
      cardNumber: cardNumber ?? this.cardNumber,
      expiry: expiry ?? this.expiry,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}
