part of 'payment_bloc.dart';

abstract class PaymentState {}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentLoaded extends PaymentState {
  final List<PaymentCardModel> cards;
  PaymentLoaded(this.cards);
}

class PaymentError extends PaymentState {
  final String message;
  PaymentError(this.message);
}
