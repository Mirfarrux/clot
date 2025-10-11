import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:clot/features/orders/domain/entities/order_entity.dart';
import 'package:clot/features/orders/domain/usecases/add_order_usecase.dart';
import 'package:clot/features/orders/domain/usecases/delete_order_usecase.dart';
import 'package:clot/features/orders/domain/usecases/get_user_order_usecase.dart';
import 'package:clot/features/orders/domain/usecases/update_order_quantity_usecase.dart';

part 'order_state.dart';
part 'order_event.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final AddOrderUsecase addOrderUsecase;
  final GetUserOrderUsecase getUserOrderUsecase;
  final DeleteOrderUsecase deleteOrderUsecase;
  final UpdateOrderQuantityUsecase updateOrderQuantityUsecase;

  StreamSubscription<List<OrderEntity>>? _orderSub;

  OrderBloc({
    required this.addOrderUsecase,
    required this.deleteOrderUsecase,
    required this.getUserOrderUsecase,
    required this.updateOrderQuantityUsecase,
  }) : super(OrderInitial()) {
    on<AddOrderEvent>((event, emit) async {
      try {
        await addOrderUsecase(event.order);
        emit(OrderSuccessState()); 
      } catch (e) {
        emit(OrdersError("Buyurtma qo‘shishda xato: $e"));
      }
    });

    on<LoadOrders>((event, emit) async {
      await _orderSub?.cancel();
      emit(OrdersLoading());
      _orderSub = getUserOrderUsecase(event.userId).listen(
        (orders) => add(OrdersUpdated(orders)), 
        onError: (e) => add(OrdersErrorEvent(e.toString())),
      );
    });

    on<OrdersUpdated>((event, emit) {
      emit(OrdersLoaded(event.orders));
    });

    on<DeleteOrderEvent>((event, emit) async {
      if (event.orderId.isEmpty) {
        emit(OrdersError("Order ID bo‘sh kelyapti"));
        return;
      }
      try {
        await deleteOrderUsecase(event.orderId);
        emit(OrderDeletedSuccess());
      } catch (e) {
        emit(OrdersError("Buyurtma o‘chirishda xato: $e"));
      }
    });

    on<UpdateOrderQuantityEvent>((event, emit) async {
      try {
        await updateOrderQuantityUsecase(event.orderId, event.newQuantity);
        emit(OrderQuantityUpdated());
      } catch (e) {
        emit(OrdersError("Miqdor yangilashda xato: $e"));
      }
    });

    on<PlaceOrder>((event, emit) async {
      emit(OrdersLoading());
      try {
        for (final order in event.orders) {
          await addOrderUsecase(order);
        }
        emit(OrderPlacedSuccess());
      } catch (e) {
        emit(OrdersError("Buyurtmalarni joylashda xato: $e"));
      }
    });

    on<OrdersErrorEvent>((event, emit) {
      emit(OrdersError(event.message));
    });
  }

  @override
  Future<void> close() {
    _orderSub?.cancel();
    return super.close();
  }
}
