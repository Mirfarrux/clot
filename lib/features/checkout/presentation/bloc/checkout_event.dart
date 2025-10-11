part of 'checkout_bloc.dart';

abstract class CheckoutEvent {}

class PlaceCheckoutOrder extends CheckoutEvent {
  final CheckoutEntity order;
  PlaceCheckoutOrder(this.order);
}

class LoadOrderHistory extends CheckoutEvent {
  final String userId;
  LoadOrderHistory({required this.userId});
}

class UpdateOrderStatus extends CheckoutEvent {
  final String orderId;
  final String newStatus; 
  UpdateOrderStatus(this.orderId, this.newStatus);
}
