import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:dartz/dartz.dart';

class UnreadNotificationsUsecase {
  final NotificationsRepository _repository;
  UnreadNotificationsUsecase(this._repository);

  Future<Either<ResponseModel, Failure>> call(String userId) async {
    return await _repository.unreadNotificatins(userId);
  }
}
