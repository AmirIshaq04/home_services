import 'dart:async';

import 'package:beatask_flutter/features/customer/data/datasources/chat_message_data_sorce.dart';
import 'package:beatask_flutter/features/customer/data/models/Message_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/get_messages_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/send_message.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/customer/messages/messages_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MessagesCubit extends Cubit<MessagesState> {
  final SendMessageUseCase sendMessageUseCase;
  final GetMessagesUsecase getMessagesUsecase;
  final MessagesSocketsDataSource messagesSocketsDataSource;
  StreamSubscription<MessageModel>? _subscription;
  MessagesCubit(
      {required this.sendMessageUseCase,
      required this.getMessagesUsecase,
      required this.messagesSocketsDataSource})
      : super(MessagesInitial());

  final List<MessageModel> _messages = [];

  void sendMessage(MessageModel message) async {
    try {
      await sendMessageUseCase(message);
      // _messages.add(message);
      // emit(MessagesLoadded(List.from(_messages)));
    } catch (_) {
      emit(MessageSendFailure());
    }
  }

  // loading messages
  Future<void> loadMessages(String user1, String user2) async {
    try {
      final messages = await getMessagesUsecase.fetchMessages(user1, user2);
      messages.sort(
          (a, b) => a.timestamp!.compareTo(b.timestamp!)); // ✅ Chronological
      _messages.clear();
      _messages.addAll(messages);
      print("📨 Loading messages for $user1 & $user2");
      print("📨 Response count: ${messages.length}");
      
      emit(MessagesLoadded(List.from(_messages)));
    } catch (_) {
      emit(MessageSendFailure());
    }
  }

  // Stream Message
  void streamMessages() {
    _subscription?.cancel();
    _subscription = getMessagesUsecase().listen((message) {
      _messages.add(message);
      emit(MessagesLoadded(List.from(_messages))); // ✅ Emit updated list
    });
  }

  @override
  Future<void> close() async {
    _subscription?.cancel();
    return super.close();
  }
}
