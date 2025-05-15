import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/auth/data/datasources/auth_datasource.dart';
import 'package:beatask_flutter/features/auth/data/models/request/document_upload_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/google_auth_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/otp_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/resgister_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class AuthRepositoriesImpl extends AuthRepository {
  final AuthDatasource _authDatasource;
  AuthRepositoriesImpl(this._authDatasource);

  @override
  Future<Either<String, Failure>> initiateGoogleSignIn() async {
    try {
      final redirectUrl = await _authDatasource.initiateGoogleSignIn();
      return Left(redirectUrl);
    } on ServerException {
      return Right(ServerFailure("Server Error"));
    } catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> register(
      ResgisterRequestModel model) async {
    try {
      final responce = await _authDatasource.signUp(model);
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
  Future<Either<ResponseModel, Failure>> uploadDocument(
    DocumentUploadRequestModel request,
  ) async {
    try {
      final formData = await request.toFormData();
      final response = await _authDatasource.uploadDocument(formData);
      return Left(response);
    } on ServerException catch (e) {
      return Right(ServerFailure(e.message));
    }
  }
}
