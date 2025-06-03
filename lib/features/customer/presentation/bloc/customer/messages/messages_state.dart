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
  final int? selectedMessageIndex;
  const MessagesLoadded(this.message, this.selectedMessageIndex);
  @override
  List<Object?> get props => [message,selectedMessageIndex];
}

class MessageSendSuccess extends MessagesState {}

class MessageSendFailure extends MessagesState {}
