import 'package:clot/features/help/domain/entities/message_entity.dart';
import 'package:clot/features/help/domain/repository/message_repository.dart';

class GetMessageUsecase {
  final MessageRepository repository;

  GetMessageUsecase(this.repository);

  Stream<List<MessageEntity>> call() {
    return repository.messages();
  }
}
