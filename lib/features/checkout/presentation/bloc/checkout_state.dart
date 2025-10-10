part of 'checkout_bloc.dart';

abstract class CheckoutState {}

class CheckoutInitial extends CheckoutState {}

class CheckoutLoading extends CheckoutState {}

class CheckoutSuccess extends CheckoutState {}

class CheckoutFailure extends CheckoutState {
  final String error;
  CheckoutFailure(this.error);
}

class CheckoutHistoryLoaded extends CheckoutState {
  final List<CheckoutEntity> orders;
  CheckoutHistoryLoaded(this.orders);
}
