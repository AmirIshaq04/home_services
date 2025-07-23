import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/sign_up_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class SignupUsecase {
  final AuthRepository _authRepository;

  SignupUsecase(this._authRepository);

  Future<Either<ResponseModel, Failure>> call(SignUpRequestModel model) async {
    return _authRepository.signUp(model);
  }
}
