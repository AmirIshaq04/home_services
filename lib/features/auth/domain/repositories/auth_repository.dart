import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/deactivate_account_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/delete_account_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/forgot_password_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/google_auth_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/otp_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/reset_password_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/create_profile_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/sign_up_request_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

abstract class AuthRepository {
  Future<Either<ResponseModel, Failure>> createProfile(
      CreateProfileRequestModel model);
  Future<Either<ResponseModel, Failure>> googleLogin(
      GoogleAuthRequestModel model);
  Future<Either<ResponseModel, Failure>> verifyOtp(OtpRequestModel model);
  Future<Either<ResponseModel, Failure>> login(
    String email,
    String password,
  );
  Future<Either<ResponseModel, Failure>> forgotPassword(
      ForgotPasswordRequestModel model);
  Future<Either<ResponseModel, Failure>> resetPassword(
    String token,
    ResetPasswordRequestModel model,
  );
  Future<ResponseModel> uploadDocument(FormData formData);
  Future<Either<ResponseModel, Failure>> deactivateAccount(
      String token, DeactivateAccountRequestModel model);
  Future<Either<ResponseModel, Failure>> deleteAccount(
      String token, DeleteAccountRequestModel model);
  Future<Either<ResponseModel, Failure>> signUp(SignUpRequestModel model);
}
