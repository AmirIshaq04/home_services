import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/notifications/data/datasources/notification_http_datasource.dart';
import 'package:beatask_flutter/features/notifications/data/models/send_notifications_model.dart';
import 'package:beatask_flutter/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:dartz/dartz.dart';

class NotificationsRepositoriesImpl extends NotificationsRepository {
  final NotificationHttpDatasource _datasource;
  NotificationsRepositoriesImpl(this._datasource);
   @override
  Future<Either<ResponseModel, Failure>> sendNotificatin(
      SendNotificationsModel model) async {
    try {
      final response = await _datasource.sendNotification(model);
      return left(response);
    } catch (e) {
      if (e is ServerException) {
        return right(ServerFailure(e.message));
      } else {
        return right(ServerFailure("Unexpected error: ${e.toString()}"));
      }
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> unreadNotificatins(
      String userId) async {
    try {
      final response = await _datasource.unreadNotifications(userId);
      return left(response);
    } catch (e) {
      if (e is ServerException) {
        return right(ServerFailure(e.message));
      } else {
        return right(ServerFailure("Unexpected error: ${e.toString()}"));
      }
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> receiveNotificatin(
      String userId) async {
    try {
      final response = await _datasource.showNotification(userId);
      return left(response);
    } catch (e) {
      if (e is ServerException) {
        return right(ServerFailure(e.message));
      } else {
        return right(ServerFailure("Unexpected error: ${e.toString()}"));
      }
    }
  }

 
}
