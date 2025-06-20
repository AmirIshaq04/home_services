import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class DeactivateAccountUsecase {
  final AuthRepository _authRepository;
  DeactivateAccountUsecase(this._authRepository);

  Future<Either<ResponseModel, Failure>> call(String token) async {
    return await _authRepository.deactivateAccount(token);
  }
}
