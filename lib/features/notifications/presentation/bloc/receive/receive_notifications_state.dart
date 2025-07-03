import 'package:equatable/equatable.dart';
import 'package:beatask_flutter/features/notifications/data/models/receive_notifications_model.dart';

abstract class ReceiveNotificationsState extends Equatable {
  const ReceiveNotificationsState();

  @override
  List<Object?> get props => [];
}

class ReceiveNotificationsInitial extends ReceiveNotificationsState {}

class ReceiveNotificationsReceived extends ReceiveNotificationsState {
  final NotificationData notification;

  const ReceiveNotificationsReceived(this.notification);

  @override
  List<Object?> get props => [notification];
}

class ReceiveNotificationsError extends ReceiveNotificationsState {
  final String message;

  const ReceiveNotificationsError(this.message);

  @override
  List<Object?> get props => [message];
}
