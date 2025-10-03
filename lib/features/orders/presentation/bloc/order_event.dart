part of 'order_bloc.dart';

abstract class OrderEvent {}

class LoadOrders extends OrderEvent {
  final String userId;
  LoadOrders(this.userId);
}

class OrdersUpdated extends OrderEvent {
  final List<OrderEntity> orders;
  OrdersUpdated(this.orders);
}

class AddOrderEvent extends OrderEvent {
  final OrderEntity order;
  AddOrderEvent(this.order);
}

class DeleteOrderEvent extends OrderEvent {
  final String orderId;
  DeleteOrderEvent(this.orderId);
}

class UpdateOrderQuantityEvent extends OrderEvent {
  final String orderId;
  final int newQuantity;

  UpdateOrderQuantityEvent(this.orderId, this.newQuantity);
}
