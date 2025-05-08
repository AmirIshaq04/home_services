import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/features/auth/data/models/request/google_auth_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class GoogleSignInUsecase {
  final AuthRepository _authRepository;

  GoogleSignInUsecase(this._authRepository);

   Future<Either<String, Failure>> call() async {
    return _authRepository.initiateGoogleSignIn();
  }
}
