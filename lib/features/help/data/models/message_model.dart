import 'package:clot/features/help/domain/entities/message_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';


class MessageModel extends Equatable {
  final String id;
  final String text;
  final MessageSender sender;
  final DateTime createdAt;

  const MessageModel({
    required this.id,
    required this.text,
    required this.sender,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'text': text,
        'sender': sender == MessageSender.user ? 'user' : 'assistant',
        'createdAt': Timestamp.fromDate(createdAt),
      };

  factory MessageModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MessageModel(
      id: doc.id,
      text: data['text'] ?? '',
      sender: (data['sender'] ?? 'assistant') == 'user'
          ? MessageSender.user
          : MessageSender.assistant,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  MessageEntity toEntity() {
    return MessageEntity(
      id: id,
      text: text,
      sender: sender,
      createdAt: createdAt,
    );
  }

  factory MessageModel.fromEntity(MessageEntity entity) {
    return MessageModel(
      id: entity.id,
      text: entity.text,
      sender: entity.sender,
      createdAt: entity.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, text, sender, createdAt];
}
