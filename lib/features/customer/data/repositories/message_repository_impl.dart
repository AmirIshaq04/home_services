import 'dart:async';

import 'package:beatask_flutter/features/customer/data/datasources/chat_message_data_sorce.dart';
import 'package:beatask_flutter/features/customer/data/models/Message_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/messages_repository.dart';

class MessageRepositoryImpl extends MessageRepository {
  MessagesSocketsDataSource messagesSocketsDataSource;
  MessageRepositoryImpl(this.messagesSocketsDataSource);

  @override
  Future<void> sendMessage(MessageModel message) async {
    messagesSocketsDataSource.sendMessage(message.toJson());
  }

  @override
  Stream<MessageModel> getMessages() {
    final controller = StreamController<MessageModel>();
    messagesSocketsDataSource.socket.on("receiveMessage", (data) {
      final message = MessageModel.fromJson(data);
      controller.add(message);
    });
    return controller.stream;
  }

  @override
  Future<List<MessageModel>> fetchMessages(
      String currentUserId, String otherUserId) async {
    return await messagesSocketsDataSource.fetchMessages(
        currentUserId, otherUserId);
  }
}
