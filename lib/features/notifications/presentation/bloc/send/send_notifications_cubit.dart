import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/notifications/data/models/send_notifications_model.dart';
import 'package:beatask_flutter/features/notifications/domain/usecases/send_notifications_usecases.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/send/send_notification_state.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SendNotificationsCubit extends Cubit<SendNotificationState> {
  final SendNotificationsUsecases _usecase;
  SendNotificationsCubit(this._usecase) : super(SendNotificationsInitial());

  Future<void> sendNotification({
    required String toUserId,
    required String title,
    required String type,
    required String jobId,
    required DateTime scheduledTime,
  }) async {
    emit(SendNotificationsLoading());
    try {
      final List<ConnectivityResult> connectivityResult =
          await Connectivity().checkConnectivity();

      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(SendNotificationFailure(
          error:
              "No internet connection. Please connect to the internet and try again.",
        ));
        return;
      }

      final model = SendNotificationsModel(
        metadata: {
          'jobId': jobId,
          'scheduledTime': scheduledTime.toUtc().toIso8601String(),
        },
        toUserId: toUserId,
        title: title,
        type: type,
      );
      final result = await _usecase.call(model);
      result.fold((response) {
        final isSuccess = response.data['success'] == true;
        if (response.statusCode == 200 && isSuccess) {
          emit(SendNotificationsSuccess(
              toUserId: toUserId,
              title: title,
              type: type,
              jobId: jobId,
              scheduledTime: scheduledTime));
          toast("Notification is sent");
        } else {
          emit(SendNotificationFailure(
              error: response.message ?? 'Something went wrong'));
        }
      }, (err) {
        emit(SendNotificationFailure(error: err.message));
      });
    } catch (e) {
      emit(SendNotificationFailure(error: e.toString()));
    }
  }
}
