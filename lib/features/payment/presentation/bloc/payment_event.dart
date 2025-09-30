part of 'payment_bloc.dart';

abstract class PaymentEvent {}

class LoadCards extends PaymentEvent {}

class AddCardEvent extends PaymentEvent {
  final PaymentCardModel card;
  AddCardEvent(this.card);
}

class RemoveCardEvent extends PaymentEvent {
  final String id;

  RemoveCardEvent(this.id);
}

class SetDefaultCardEvent extends PaymentEvent {
  final String id;

  SetDefaultCardEvent(this.id);
}
