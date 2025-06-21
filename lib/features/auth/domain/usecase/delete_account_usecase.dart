import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/delete_account_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteAccountUsecase {
  final AuthRepository _authRepository;
  DeleteAccountUsecase(this._authRepository);

  Future<Either<ResponseModel, Failure>> call(
      String token, DeleteAccountRequestModel model) async {
    return await _authRepository.deleteAccount(token, model);
  }
}
