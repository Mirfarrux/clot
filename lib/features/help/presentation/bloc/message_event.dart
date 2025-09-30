part of 'message_bloc.dart';

abstract class MessageEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MessageStarted extends MessageEvent {}

class SendMessage extends MessageEvent {
  final String text;

  SendMessage(this.text);

  @override
  List<Object?> get props => [text];
}

class MessagesUpdated extends MessageEvent {
  final List<MessageEntity> messages;

  MessagesUpdated(this.messages);

  @override
  List<Object?> get props => [messages];
}

class MessagesError extends MessageEvent {
  final String error;

  MessagesError(this.error);

  @override
  List<Object?> get props => [error];
}
