import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/create_profile_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class CreateProfileUsecase {
  final AuthRepository _authRepository;
  CreateProfileUsecase(this._authRepository);

  Future<Either<ResponseModel, Failure>> call(
      CreateProfileRequestModel model) async {
    return _authRepository.createProfile(model);
  }
}
