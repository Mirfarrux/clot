part of 'order_bloc.dart';

abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrdersLoading extends OrderState {}

class OrdersLoaded extends OrderState {
  final List<OrderEntity> orders;
  OrdersLoaded(this.orders);
}

class OrderSuccessState extends OrderState {} // 🔥 AddOrderEvent uchun

class OrderDeletedSuccess extends OrderState {}

class OrderQuantityUpdated extends OrderState {}

class OrderPlacedSuccess extends OrderState {}

class OrdersError extends OrderState {
  final String message;
  OrdersError(this.message);
}
