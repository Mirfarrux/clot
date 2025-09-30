import 'package:clot/features/help/domain/repository/message_repository.dart';

class SendMessageUseCase {
  final MessageRepository repository;

  SendMessageUseCase(this.repository);

  Future<void> call(String message) {
    return repository.sendUserMessage(message);
  }
}
