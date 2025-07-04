import 'package:beatask_flutter/features/notifications/data/models/receive_notifications_model.dart';
import 'package:beatask_flutter/features/notifications/data/models/unread_notifications_model.dart';
import 'package:beatask_flutter/features/notifications/domain/usecases/receive_notifications_usecase.dart';
import 'package:beatask_flutter/features/notifications/domain/usecases/unread_notifications_usecase.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/show/show_notifications_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShowNotificationsCubit extends Cubit<ShowNotificationsState> {
  final ReceiveNotificationsUsecase _notificationsUsecase;
  final UnreadNotificationsUsecase _usecase;
  ShowNotificationsCubit(this._notificationsUsecase, this._usecase)
      : super(ShowNotificationsInitial());
  Future<void> showNotifications({required String userId}) async {
    emit(ShowNotificationsLoading());
    try {
      final result = await _notificationsUsecase.call(userId);
      result.fold((response) {
        final isSuccess = response.data['success'] == true;

        if (response.statusCode == 200 && isSuccess) {
          final notifications =
              ReceiveNotificationsModel.fromJson(response.data);
          emit(ShowNotificationsSuccess(notifications.data));
          print(notifications);
        } else {
          emit(ShowNotificationsFailure(
              error: response.message ?? 'Something went wrong'));
        }
      }, (err) {
        emit(ShowNotificationsFailure(error: err.message));
      });
    } catch (e) {
      emit(ShowNotificationsFailure(error: e.toString()));
    }
  }

  Future<void> unreadNotifications({required String userId}) async {
    try {
      final result = await _usecase.call(userId);
      result.fold((response) {
        final isSuccess = response.data['success'] == true;

        if (response.statusCode == 200 && isSuccess) {
          final model = UnreadNotificationsModel.fromJson(response.data);
          emit(ShowNotificationsUnreadCountSuccess(model.unreadCount));
          print(model.unreadCount);
        } else {
          emit(ShowNotificationsFailure(
              error: response.message ?? 'Something went wrong'));
        }
      }, (err) {
        emit(ShowNotificationsFailure(error: err.message));
      });
    } catch (e) {
      emit(ShowNotificationsFailure(error: e.toString()));
    }
  }
}
