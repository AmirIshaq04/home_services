import 'package:beatask_flutter/features/customer/data/models/Message_model.dart';

abstract class MessageRepository {
  Future<void> sendMessage(MessageModel message);
  Stream<MessageModel> getMessages();
  Future<List<MessageModel>> fetchMessages(
      String currentUserId, String otherUserId);
}
