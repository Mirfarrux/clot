import 'package:clot/features/checkout/domain/entities/checkout_entity.dart';
import 'package:clot/features/checkout/domain/usecase/get_user_orders.dart';
import 'package:clot/features/checkout/domain/usecase/place_order.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'checkout_event.dart';
part 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  final PlaceOrder placeOrder;
  final GetUserOrders getUserOrders;

  CheckoutBloc({required this.placeOrder, required this.getUserOrders})
    : super(CheckoutInitial()) {
    on<PlaceCheckoutOrder>((event, emit) async {
      emit(CheckoutLoading());
      try {
        await placeOrder(event.order);
        emit(CheckoutSuccess());
      } catch (e) {
        emit(CheckoutFailure(e.toString()));
      }
    });

    on<LoadOrderHistory>((event, emit) async {
      emit(CheckoutLoading());
      try {
        final orders = await getUserOrders(event.userId);
        emit(CheckoutHistoryLoaded(orders));
      } catch (e) {
        emit(CheckoutFailure(e.toString()));
      }
    });

    // NEW: UpdateOrderStatus handler
    on<UpdateOrderStatus>((event, emit) async {
      if (state is CheckoutHistoryLoaded) {
        try {
          final currentOrders = (state as CheckoutHistoryLoaded).orders;
          final updatedOrders = currentOrders.map((order) {
            if (order.id == event.orderId) {
              return order.copyWith(status: event.newStatus);
            }
            return order;
          }).toList();


          emit(CheckoutHistoryLoaded(updatedOrders));
        } catch (e) {
          emit(CheckoutFailure(e.toString()));
        }
      }
    });
  }
}
