import 'package:equatable/equatable.dart';

enum MessageSender { user, assistant }

class MessageEntity extends Equatable {
  final String id;
  final String text;
  final MessageSender sender;
  final DateTime createdAt;

  const MessageEntity({
    required this.id,
    required this.text,
    required this.sender,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, text, sender, createdAt];
}
