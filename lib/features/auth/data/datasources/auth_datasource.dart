import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/api_strings.dart';
import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/auth/data/models/request/resgister_request_model.dart';
import 'package:dio/dio.dart';

class AuthDatasource {
  final BaseHttp _baseHttp;
  AuthDatasource(this._baseHttp);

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
