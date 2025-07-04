import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/api_strings.dart';
import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/notifications/data/models/send_notifications_model.dart';
import 'package:dio/dio.dart';

class NotificationHttpDatasource {
  final BaseHttp _baseHttp;

  NotificationHttpDatasource(this._baseHttp);

  Future<ResponseModel> sendNotification(SendNotificationsModel model) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.sendNotification,
        data: model.toJson(),
        addToCache: false,
      );
      final decodedResponse =
          response is String ? json.decode(response) : response;
      final dioResponse = _baseHttp.lastResponse;
      kLog("status Code${dioResponse?.statusCode}");
      kLog("Api response$response");
      kLog("Sending notification JSON: ${jsonEncode(model.toJson())}");
      return ResponseModel(
        message: decodedResponse['message'],
        error: decodedResponse["error"]?.toString(),
        statusCode: dioResponse?.statusCode,
        data: dioResponse?.data,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.unknown ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException("No internet connection. Please try again.");
      } else {
        throw ServerException("Something went wrong: ${e.message}");
      }
    }
  }

  Future<ResponseModel> showNotification(String userId) async {
    try {
      final response = await _baseHttp.get(
        endPointURL: "${ApiKeys.receiveNotifications}/$userId",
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
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.unknown ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException("No internet connection. Please try again.");
      } else {
        throw ServerException("Something went wrong: ${e.message}");
      }
    }
  }

  Future<ResponseModel> unreadNotifications(String userId) async {
    try {
      final response = await _baseHttp.get(
        endPointURL: "${ApiKeys.unreadNotifications}/$userId",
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
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.unknown ||
          e.type == DioExceptionType.receiveTimeout) {
        throw ServerException("No internet connection. Please try again.");
      } else {
        throw ServerException("Something went wrong: ${e.message}");
      }
    }
  }
}
