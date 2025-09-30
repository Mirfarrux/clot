import 'package:clot/features/payment/domain/entities/payment_entity.dart';
import 'package:clot/features/payment/domain/usecases/add_card_usecase.dart';
import 'package:clot/features/payment/domain/usecases/get_cards_usecase.dart';
import 'package:clot/features/payment/domain/usecases/remove_card_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final GetCardsUsecase getCards;
  final AddCardUsecase addCard;
  final RemoveCardUsecase removeCard;

  PaymentBloc({
    required this.getCards,
    required this.addCard,
    required this.removeCard,
  }) : super(PaymentInitial()) {
    on<LoadCards>(_onLoad);
    on<AddCardEvent>(_onAdd);
    on<RemoveCardEvent>(_onRemove);
  }

  Future<void> _onLoad(LoadCards event, Emitter<PaymentState> emit) async {
    emit(PaymentLoading());
    try {
      final cards = await getCards();
      emit(PaymentLoaded(cards));
    } catch (ex) {
      emit(PaymentError(ex.toString()));
    }
  }

  Future<void> _onAdd(AddCardEvent event, Emitter<PaymentState> emit) async {
    try {
      await addCard(event.card);
      final cards = await getCards();
      emit(PaymentLoaded(cards));
    } catch (ex) {
      emit(PaymentError(ex.toString()));
    }
  }

  Future<void> _onRemove(
    RemoveCardEvent event,
    Emitter<PaymentState> emit,
  ) async {
    try {
      await removeCard(event.id);
      final cards = await getCards();
      emit(PaymentLoaded(cards));
    } catch (ex) {
      emit(PaymentError(ex.toString()));
    }
  }

}
