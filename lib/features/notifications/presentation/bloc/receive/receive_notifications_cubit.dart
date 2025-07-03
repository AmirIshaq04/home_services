import 'dart:async';

import 'package:beatask_flutter/core/services/notifications_helper/notifications_helper.dart';
import 'package:beatask_flutter/features/notifications/data/datasources/notifications_datasource.dart';
import 'package:beatask_flutter/features/notifications/data/models/receive_notifications_model.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/receive/receive_notifications_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReceiveNotificationsCubit extends Cubit<ReceiveNotificationsState> {
  final NotificationsDatasource _datasource;
  StreamSubscription<Map<String, dynamic>>? _subscription;
  ReceiveNotificationsCubit(
    this._datasource,
  ) : super(ReceiveNotificationsInitial());

  void startListening() {
    _subscription = _datasource.notificationStream.listen(
      (event) async {
        try {
          final notification = Data.fromJson(event);
          emit(ReceiveNotificationsReceived(notification));
            await NotificationsHelper.showNotifications(
            title: notification.title,
            body:
                "You have a new ${notification.type} scheduled for ${notification.metadata.scheduledTime}",
          );
        } catch (e) {
          emit(const ReceiveNotificationsError("Failed to parse notification"));
        }
      },
      onError: (e) {
        emit(ReceiveNotificationsError(e.toString()));
      },
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
