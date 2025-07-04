import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/notifications/data/models/send_notifications_model.dart';
import 'package:dartz/dartz.dart';

///write all local/remote api function signatures here
abstract class NotificationsRepository {
  Future<Either<ResponseModel, Failure>> sendNotificatin(
      SendNotificationsModel model);
  Future<Either<ResponseModel, Failure>> receiveNotificatin(String userId);
  Future<Either<ResponseModel, Failure>> unreadNotificatins(String userId);
}
