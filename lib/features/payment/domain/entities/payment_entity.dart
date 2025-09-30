class PaymentEntity {
  final String id;
  final String cardHolder;
  final String cardNumber;
  final String expiry;
  final bool isDefault;

  const PaymentEntity({
    required this.id,
    required this.cardHolder,
    required this.cardNumber,
    required this.expiry,
    required this.isDefault,
  });
}
