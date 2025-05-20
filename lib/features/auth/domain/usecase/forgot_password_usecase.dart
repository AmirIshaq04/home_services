import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/forgot_password_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class ForgotPasswordUsecase {
  final AuthRepository _authRepository;

  ForgotPasswordUsecase(this._authRepository);

  Future<Either<ResponseModel, Failure>> call(ForgotPasswordRequestModel model) async {
    return await _authRepository.forgotPassword(model);
  }
}
