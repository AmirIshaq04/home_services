import 'package:beatask_flutter/features/customer/data/models/Message_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/messages_repository.dart';


class GetMessagesUsecase {
  MessageRepository messageRepository;
  GetMessagesUsecase(this.messageRepository);

  Stream<MessageModel> call() => messageRepository.getMessages();
  // For fetching old messages
  Future<List<MessageModel>> fetchMessages(String currentUserId, String otherUserId) {
    return messageRepository.fetchMessages(currentUserId, otherUserId);
  }
}
