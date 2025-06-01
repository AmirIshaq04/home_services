import 'package:beatask_flutter/features/customer/data/models/Message_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/messages_repository.dart';

class SendMessageUseCase {
  MessageRepository messageRepository;

  SendMessageUseCase(this.messageRepository);
  Future<void> call(MessageModel message) async {
    await messageRepository.sendMessage(message);
  }
}
