import 'dart:async';

import 'package:beatask_flutter/core/services/notifications_helper/notifications_helper.dart';
import 'package:beatask_flutter/features/notifications/data/datasources/notifications_datasource.dart';
import 'package:beatask_flutter/features/notifications/data/models/receive_notifications_model.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/receive/receive_notifications_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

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
          final notification = NotificationData.fromJson(event);
          emit(ReceiveNotificationsReceived(notification));

          final isAppForeGround = WidgetsBinding.instance.lifecycleState ==
              AppLifecycleState.resumed;

          final formattedTime = DateFormat('MMM d, yyyy – hh:mm a')
              .format(notification.metadata.scheduledTime.toLocal());

          final message =
              "You have a new ${notification.type} scheduled for $formattedTime";

          if (isAppForeGround) {
            NotificationsHelper.showInAppNotificationBanner(
              title: notification.title,
              message: message,
            );
          } else {
            // await NotificationsHelper.showNotifications(
            //   title: notification.title,
            //   body: message,
            // );
          }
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
