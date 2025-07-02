import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/notifications/data/models/send_notifications_model.dart';
import 'package:beatask_flutter/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:dartz/dartz.dart';

class SendNotificationsUsecases {
  final NotificationsRepository _repository;
  SendNotificationsUsecases(this._repository);

  Future<Either<ResponseModel, Failure>> call(
      SendNotificationsModel model) async {
    return await _repository.sendNotificatin(model);
  }
}
