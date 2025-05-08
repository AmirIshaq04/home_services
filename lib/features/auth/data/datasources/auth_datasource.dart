import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/api_strings.dart';
import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/auth/data/models/request/google_auth_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/resgister_request_model.dart';
import 'package:dio/dio.dart';

class AuthDatasource {
  final BaseHttp _baseHttp;
  AuthDatasource(this._baseHttp);
  Future<String> initiateGoogleSignIn() async {
    try {
      final response = await _baseHttp.get(
        endPointURL: ApiKeys.googleLogin,
        addToCache: false,
      );

      // Parse the URL from JSON (if backend sends JSON)
      final url = response['url']
          as String; // Or just `response` if backend sends plain text
      return url;
    } on DioException catch (e) {
      throw ServerException(e.toString());
    }
  }
  //   Future<String> initiateGoogleSignIn() async {
  //   try {
  //     final response = await _baseHttp.get(
  //       endPointURL: ApiKeys.googleLogin,
  //       addToCache: false,
  //     );

  //     return response as String;
  //   } on DioException catch (e) {
  //     throw ServerException(e.toString());
  //   }
  // }

  Future<ResponseModel> signUp(ResgisterRequestModel model) async {
    try {
      var response = await _baseHttp.post(
        endPointURL: ApiKeys.register,
        addToCache: false,
        data: model.toJson(),
      );
      kLog("Response: $response");
      return ResponseModel.fromJson(response);
    } on DioException catch (e) {
      kLog(
        e.message.toString(),
      );
      throw ServerException(
        e.toString(),
      );
    } catch (e) {
      kLog(
        e.toString(),
      );
      rethrow;
    }
  }
}
