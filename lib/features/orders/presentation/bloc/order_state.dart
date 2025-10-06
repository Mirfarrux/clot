part of 'order_bloc.dart';

abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrdersLoading extends OrderState {}

class OrdersLoaded extends OrderState {
  final List<OrderEntity> orders;
  OrdersLoaded(this.orders);
}

class OrdersError extends OrderState {
  final String message;
  OrdersError(this.message);
}

class OrderPlacedSuccess extends OrderState {}