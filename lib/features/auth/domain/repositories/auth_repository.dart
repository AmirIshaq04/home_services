import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/google_auth_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/resgister_request_model.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<ResponseModel, Failure>> register(ResgisterRequestModel model);
   Future<Either<String, Failure>> initiateGoogleSignIn(); 
}
