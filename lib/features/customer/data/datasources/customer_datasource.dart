import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/api_strings.dart';
import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:dio/dio.dart';

///signature of all api events here
 class CustomerDatasource {
  final BaseHttp _baseHttp;
  CustomerDatasource(this._baseHttp);

  Future<ResponseModel> getServices() async {
    try {
      final response = await _baseHttp.get(
        endPointURL: ApiKeys.getServices,
        addToCache: false,
      );
      final decodedResponse =
          response is String ? json.decode(response) : response;
      final dioResponse = _baseHttp.lastResponse;
      kLog("status Code${dioResponse?.statusCode}");
      kLog("Api response$response");
      return ResponseModel(
        message: decodedResponse['message'],
        error: decodedResponse["error"]?.toString(),
        statusCode: dioResponse?.statusCode,
        data: dioResponse?.data,
      );
    } on DioException catch (e) {
      throw ServerException(e.toString());
    }
  }
}
