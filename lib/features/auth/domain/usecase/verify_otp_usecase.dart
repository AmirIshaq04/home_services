import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/otp_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class VerifyOtpUsecases {
  final AuthRepository _authRepository;

  VerifyOtpUsecases(this._authRepository);

  Future<Either<ResponseModel, Failure>> call(OtpRequestModel model) async {
    return await _authRepository.verifyOtp(model);
  }
}
