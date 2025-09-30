import 'package:clot/features/help/data/models/message_model.dart';
import 'package:clot/features/help/data/source/message_remote_data_source.dart';
import 'package:clot/features/help/domain/entities/message_entity.dart';
import 'package:clot/features/help/domain/repository/message_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MessageRepositoryImpl implements MessageRepository {
  final MessageRemoteDataSource remote;
  final FirebaseAuth auth;

  MessageRepositoryImpl({required this.remote, required this.auth});

  @override
  Stream<List<MessageEntity>> messages() {
    return remote.messagesStream().map(
      (models) => models.map((m) => m.toEntity()).toList(),
    );
  }

  @override
  Future<void> sendUserMessage(String text) async {
    final now = DateTime.now();
    final uid = auth.currentUser?.uid;
    if (uid == null) {
      throw Exception('Not authenticated');
    }

    final userMessage = MessageModel(
      id: '',
      text: text,
      sender: MessageSender.user,
      createdAt: now,
    );
    await remote.saveMessageToFirestore(userMessage);

    final aiText = await remote.getAIResponse(text);
    final aiMessage = MessageModel(
      id: '',
      text: aiText,
      sender: MessageSender.assistant,
      createdAt: DateTime.now(),
    );
    await remote.saveMessageToFirestore(aiMessage);
  }
}
