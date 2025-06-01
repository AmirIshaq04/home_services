import 'package:beatask_flutter/features/customer/data/models/Message_model.dart';
import 'package:equatable/equatable.dart';

class MessagesState extends Equatable {
  const MessagesState();
  @override
  List<Object?> get props => [];
}

class MessagesInitial extends MessagesState {}

class MessagesLoadded extends MessagesState {
  final List<MessageModel> message;
  const MessagesLoadded(this.message);
  @override
  List<Object?> get props => [message];
}

class MessageSendSuccess extends MessagesState {}

class MessageSendFailure extends MessagesState {}
