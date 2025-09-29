import 'package:clot/features/payment/data/models/payment_card_model.dart';
import 'package:clot/features/payment/domain/repository/payment_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository repository;
  PaymentBloc(this.repository) : super(PaymentInitial()) {
    on<LoadCards>(_onLoad);
    on<AddCardEvent>(_onAdd);
    on<RemoveCardEvent>(_onRemove);
    on<SetDefaultCardEvent>(_onSetDefault);
  }

  Future<void> _onLoad(LoadCards event, Emitter<PaymentState> emit) async {
    emit(PaymentLoading());
    try {
      final cards = await repository.getCards();
      emit(PaymentLoaded(cards));
    } catch (ex) {
      emit(PaymentError(ex.toString()));
    }
  }

  Future<void> _onAdd(AddCardEvent event, Emitter<PaymentState> emit) async {
    try {
      await repository.addCard(event.card);
      final cards = await repository.getCards();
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
      await repository.removeCard(event.id);
      final cards = await repository.getCards();
      emit(PaymentLoaded(cards));
    } catch (ex) {
      emit(PaymentError(ex.toString()));
    }
  }

  Future<void> _onSetDefault(
    SetDefaultCardEvent event,
    Emitter<PaymentState> emit,
  ) async {
    try {
      await repository.setDefaultCard(event.id);
      final cards = await repository.getCards();
      emit(PaymentLoaded(cards));
    } catch (ex) {
      emit(PaymentError(ex.toString()));
    }
  }
}
