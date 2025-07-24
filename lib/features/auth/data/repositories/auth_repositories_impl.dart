import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/auth/data/datasources/auth_datasource.dart';
import 'package:beatask_flutter/features/auth/data/models/request/deactivate_account_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/delete_account_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/forgot_password_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/google_auth_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/otp_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/reset_password_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/create_profile_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/sign_up_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class AuthRepositoriesImpl extends AuthRepository {
  final AuthDatasource _authDatasource;
  AuthRepositoriesImpl(this._authDatasource);

  @override
  Future<Either<ResponseModel, Failure>> signUp(
      SignUpRequestModel model) async {
    try {
      final response = await _authDatasource.signupCall(model);
      return Left(response);
    } on ServerException catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> deleteAccount(
      String token, DeleteAccountRequestModel model) async {
    try {
      final response = await _authDatasource.deleteAccount(token, model);
      return Left(response);
    } on ServerException {
      return Right(
        const ServerFailure("Server Failure"),
      );
    } catch (e) {
      return Right(
        const ServerFailure("Server Failure"),
      );
    }
  }

//
  @override
  Future<Either<ResponseModel, Failure>> deactivateAccount(
      String token, DeactivateAccountRequestModel model) async {
    try {
      final response = await _authDatasource.deactivateAccount(token, model);
      return Left(response);
    } on ServerException {
      return Right(
        const ServerFailure("Server Failure"),
      );
    } catch (e) {
      return Right(
        const ServerFailure("Server Failure"),
      );
    }
  }

//
  @override
  Future<Either<ResponseModel, Failure>> createProfile(
      CreateProfileRequestModel model) async {
    try {
      final responce = await _authDatasource.createProfile(model);
      return left(responce);
    } on ServerException {
      return right(
        const ServerFailure("Server Failure"),
      );
    } catch (e) {
      return right(
        const ServerFailure("Server Failure"),
      );
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> googleLogin(
      GoogleAuthRequestModel model) async {
    try {
      final response = await _authDatasource.googleLogin(model);
      return Left(response);
    } on ServerException catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> resetPassword(
    String token,
    ResetPasswordRequestModel model,
  ) async {
    try {
      final response = await _authDatasource.resetPassword(
        model.password,
        token,
      );
      kLog(response.toJson().toString());
      return left(response);
    } on ServerException {
      return right(const ServerFailure('Server failure'));
    } catch (e) {
      return right(const ConnectionFailure('Connection failure'));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await _authDatasource.login(
        email,
        password,
      );
      kLog(response.toJson().toString());
      return left(response);
    } on ServerException {
      return right(const ServerFailure('Server failure'));
    } catch (e) {
      return right(const ConnectionFailure('Connection failure'));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> forgotPassword(
      ForgotPasswordRequestModel model) async {
    try {
      final response = await _authDatasource.forgotPassword(
        model.email,
      );
      kLog(response.toJson().toString());
      return left(response);
    } on ServerException {
      return right(const ServerFailure('Server failure'));
    } catch (e) {
      return right(const ConnectionFailure('Connection failure'));
    }
  }

  @override
  Future<ResponseModel> uploadDocument(FormData formData) async {
    try {
      return await _authDatasource.uploadDocument(formData);
    } on ServerException catch (e) {
      kLog(e.message);
      rethrow;
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> verifyOtp(
      OtpRequestModel model) async {
    try {
      final response = await _authDatasource.verifyOtp(model);

      return left(response);
    } on ServerException {
      return right(const ServerFailure('[verifyOtp]: Server failure'));
    } catch (e) {
      return right(const ConnectionFailure('[verifyOtp]: Connection failure'));
    }
  }
}
