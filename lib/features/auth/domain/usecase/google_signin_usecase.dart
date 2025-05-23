import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/google_auth_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class GoogleLoginUseCase {
  final AuthRepository _authRepository;

  GoogleLoginUseCase(this._authRepository);

  Future<Either<ResponseModel, Failure>> call(
      GoogleAuthRequestModel model) async {
    return _authRepository.googleLogin(model);
  }
}
