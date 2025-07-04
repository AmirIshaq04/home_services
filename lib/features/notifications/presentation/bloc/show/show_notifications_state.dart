import 'package:beatask_flutter/features/notifications/data/models/receive_notifications_model.dart';
import 'package:equatable/equatable.dart';

abstract class ShowNotificationsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ShowNotificationsInitial extends ShowNotificationsState {}

class ShowNotificationsLoading extends ShowNotificationsState {}

class ShowNotificationsSuccess extends ShowNotificationsState {
  final List<NotificationData> notifications;
  ShowNotificationsSuccess(this.notifications);
  ShowNotificationsSuccess copyWith({
    List<NotificationData>? notifications,
  }) {
    return ShowNotificationsSuccess(
      notifications ?? this.notifications,
    );
  }

  @override
  List<Object?> get props => [notifications];
}

class ShowNotificationsUnreadCountSuccess extends ShowNotificationsState {
  final int unreadCount;

  ShowNotificationsUnreadCountSuccess(this.unreadCount);

  @override
  List<Object?> get props => [unreadCount];
}

class ShowNotificationsFailure extends ShowNotificationsState {
  final String error;

  ShowNotificationsFailure({required this.error});
  @override
  List<Object?> get props => [error];
}
