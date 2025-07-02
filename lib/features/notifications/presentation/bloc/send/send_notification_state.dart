import 'package:equatable/equatable.dart';

abstract class SendNotificationState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SendNotificationsInitial extends SendNotificationState {}

class SendNotificationsLoading extends SendNotificationState {}

class SendNotificationsSuccess extends SendNotificationState {
  final String toUserId;
  final String title;
  final String type;
  final String jobId;
  final DateTime scheduledTime;

  SendNotificationsSuccess(
      {required this.toUserId,
      required this.title,
      required this.type,
      required this.jobId,
      required this.scheduledTime});
  SendNotificationsSuccess copWith({
    String? toUserId,
    String? title,
    String? type,
    String? jobId,
    DateTime? scheduledTime,
  }) {
    return SendNotificationsSuccess(
        toUserId: toUserId ?? this.toUserId,
        title: title ?? this.title,
        jobId: jobId ?? this.jobId,
        type: type ?? this.type,
        scheduledTime: scheduledTime ?? this.scheduledTime);
  }

  @override
  List<Object?> get props => [toUserId, title, jobId, type, scheduledTime];
}

class SendNotificationFailure extends SendNotificationState {
  final String error;

  SendNotificationFailure({required this.error});
  @override
  List<Object?> get props => [error];
}
