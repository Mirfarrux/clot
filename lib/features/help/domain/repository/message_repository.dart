import 'package:clot/features/help/domain/entities/message_entity.dart';

abstract class MessageRepository {
  Stream<List<MessageEntity>> messages();
  Future<void> sendUserMessage(String text);
}
