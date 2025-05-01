import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/resgister_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class RegisterUsecase {
  final AuthRepository _authRepository;
  RegisterUsecase(this._authRepository);

  Future<Either<ResponseModel, Failure>> call(
      ResgisterRequestModel model) async {
    return _authRepository.register(model);
  }
}
