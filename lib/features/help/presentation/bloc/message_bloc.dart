import 'dart:async';
import 'package:clot/features/help/domain/entities/message_entity.dart';
import 'package:clot/features/help/domain/usecases/get_message_usecase.dart';
import 'package:clot/features/help/domain/usecases/send_message_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'message_event.dart';
part 'message_state.dart';

class MessageBloc extends Bloc<MessageEvent, MessageState> {
  final SendMessageUseCase sendMessageUseCase;
  final GetMessageUsecase getMessageUsecase;
  StreamSubscription<List<MessageEntity>>? _sub;

  MessageBloc({
    required this.sendMessageUseCase,
    required this.getMessageUsecase,
  }) : super(MessageInitial()) {
    on<MessageStarted>(_onStarted);
    on<SendMessage>(_onSendMessage);
    on<MessagesUpdated>((event, emit) {
      emit(MessageLoaded(event.messages));
    });
    on<MessagesError>((event, emit) {
      emit(MessageError(event.error));
    });
  }

  Future<void> _onStarted(
    MessageStarted event,
    Emitter<MessageState> emit,
  ) async {
    emit(MessageLoading());
    await _sub?.cancel();
    _sub = getMessageUsecase().listen(
      (messages) {
        add(MessagesUpdated(messages));
      },
      onError: (e) {
        add(MessagesError(e.toString()));
      },
    );
  }

  Future<void> _onSendMessage(
    SendMessage event,
    Emitter<MessageState> emit,
  ) async {
    try {
      await sendMessageUseCase(event.text);
    } catch (e) {
      emit(MessageError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
