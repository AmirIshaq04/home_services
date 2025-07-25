import 'dart:convert';
import 'package:beatask_flutter/core/common/constants/api_strings.dart';
import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/auth/data/models/request/deactivate_account_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/delete_account_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/google_auth_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/otp_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/create_profile_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/sign_up_request_model.dart';
import 'package:dio/dio.dart';

class AuthDatasource {
  final BaseHttp _baseHttp;
  AuthDatasource(this._baseHttp);

  Future<ResponseModel> signupCall(SignUpRequestModel model) async {
    try {
      var response = await _baseHttp.post(
        endPointURL: ApiKeys.signUp,
        addToCache: false,
        header: {
          "x-client-device": "mobile",
          "x-client-ip": "mobile",
        },
        data: model.toJson(),
      );

      final dioResponse = _baseHttp.lastResponse;
      return ResponseModel(
        message: response["message"]?.toString(),
        error: response["error"]?.toString(),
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

  Future<ResponseModel> deleteAccount(
      String token, DeleteAccountRequestModel model) async {
    try {
      var response = await _baseHttp.delete(
          endPointURL: ApiKeys.deleteAccount,
          data: model.toJson(),
          header: {
            'Authorization': 'Bearer $token',
            'Content-type': 'application/json',
          });
      var dioResponse = _baseHttp.lastResponse;

      return ResponseModel(
        statusCode: dioResponse?.statusCode,
        message: response["message"]?.toString() ?? "No Message",
        error: response['error'],
        data: response['data'],
      );
    } on DioException catch (e) {
      throw ServerException(e.toString());
    }
  }

//
  Future<ResponseModel> deactivateAccount(
      String token, DeactivateAccountRequestModel model) async {
    try {
      var response = await _baseHttp.post(
          endPointURL: ApiKeys.deactiveAccount,
          data: model.toJson(),
          header: {
            'Authorization': 'Bearer $token',
            'Content-type': 'application/json',
          });
      var dioResponse = _baseHttp.lastResponse;
      return ResponseModel(
        statusCode: dioResponse?.statusCode,
        message: response["message"]?.toString() ?? "No Message",
        error: response['error'],
        data: response['data'],
      );
    } on DioException catch (e) {
      throw ServerException(e.toString());
    }
  }
  //

  //
  Future<ResponseModel> createProfile(CreateProfileRequestModel model) async {
    try {
      final formData = await model.toFormData();

      kLog(
          "Sending fields: ${formData.fields.map((e) => '${e.key}: ${e.value}')}");
      if (formData.files.isNotEmpty) {
        kLog("Sending file: ${formData.files.first.value.filename}");
      }

      var response = await _baseHttp.post<Map<String, dynamic>>(
        endPointURL: ApiKeys.customerRegister,
        addToCache: false,
        data: formData,
      );

      if (response == null) {
        throw ServerException("Empty response from server");
      }
      final dioResponse = _baseHttp.lastResponse;
      return ResponseModel(
        message: response["message"]
                ?.toString()
                .replaceAll("[", "")
                .replaceAll("]", "") ??
            'No message',
        error: response["error"],
        statusCode: dioResponse?.statusCode,
        data: response["data"],
      );
    } on DioException catch (e) {
      String errorMessage = 'Registration failed';

      if (e.response?.data != null) {
        if (e.response!.data is Map) {
          errorMessage = e.response!.data['message'] ??
              e.response!.data['error'] ??
              'Server error ${e.response!.statusCode}';
        } else {
          errorMessage = e.response!.data.toString();
        }
      }

      throw ServerException(errorMessage);
    }
  }

  Future<ResponseModel> googleLogin(GoogleAuthRequestModel model) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.googleLogin,
        data: model.toJson(),
        addToCache: false,
      );
      final decodedResponse =
          response is String ? json.decode(response) : response;
      final dioResponse = _baseHttp.lastResponse;
      kLog("status Code${dioResponse?.statusCode}");
      kLog("Api response$response");
      return ResponseModel(
        message: decodedResponse['message'] ?? 'Login successful',
        error: decodedResponse["error"]?.toString(),
        statusCode: dioResponse?.statusCode,
        data: {
          "token": decodedResponse["token"],
          "user": decodedResponse["user"],
        },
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

  Future<ResponseModel> resetPassword(String password, String token) async {
    try {
      var response = await _baseHttp.post(
        endPointURL: "${ApiKeys.resetPassword}/$token",
        addToCache: false,
        data: {
          "password": password,
        },
      );
      final decodedResponse =
          response is String ? json.decode(response) : response;
      final dioResponse = _baseHttp.lastResponse;
      kLog("status Code${dioResponse?.statusCode}");
      kLog("Api response$response");
      return ResponseModel(
        message: decodedResponse["message"]?.toString(),
        error: decodedResponse["error"]?.toString(),
        statusCode: dioResponse?.statusCode,
        data: {},
      );
    } on DioException catch (e) {
      kLog(e.message.toString());
      throw ServerException(e.toString());
    } catch (e) {
      kLog(e.toString());
      rethrow;
    }
  }

  Future<ResponseModel> forgotPassword(String email) async {
    try {
      var response = await _baseHttp.post(
        endPointURL: ApiKeys.forgotPassword,
        addToCache: false,
        data: {
          "email": email,
        },
      );

      final dioResponse = _baseHttp.lastResponse;
      kLog('Status Code: ${dioResponse?.statusCode}');
      kLog('API Response: $response');
      return ResponseModel(
        message: response["message"]?.toString(),
        error: response["error"]?.toString(),
        statusCode: dioResponse?.statusCode ?? 200,
        data: {},
      );
    } on DioException catch (e) {
      kLog(e.message.toString());
      throw ServerException(e.toString());
    } catch (e) {
      kLog(e.toString());
      rethrow;
    }
  }

  Future<ResponseModel> login(String email, String password) async {
    try {
      var response = await _baseHttp.post(
        endPointURL: ApiKeys.login,
        addToCache: false,
        header: {
          "x-client-device": "mobile",
          "x-client-ip": "mobile",
        },
        data: {
          "email": email,
          "password": password,
        },
      );

      final dioResponse = _baseHttp.lastResponse;
      return ResponseModel(
        message: response["message"]?.toString(),
        error: response["error"]?.toString(),
        statusCode: dioResponse?.statusCode ?? 200,
        data: {'user': response["user"]},
      );
    } on DioException catch (e) {
      kLog("DioException: ${e.message}");
      throw ServerException(e.toString());
    } catch (e) {
      kLog("Exception: ${e.toString()}");
      rethrow;
    }
  }

  Future<ResponseModel> uploadDocument(FormData formData) async {
    try {
      final response = await _baseHttp.post<Map<String, dynamic>>(
        endPointURL: ApiKeys.uploadDocuments,
        data: formData,
      );

      if (response == null) {
        throw ServerException('Received null response from server');
      }

      return ResponseModel.fromJson(response);
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message']?.toString() ?? 'Document upload failed',
      );
    }
  }

  Future<ResponseModel> verifyOtp(OtpRequestModel model) async {
    try {
      final response = await _baseHttp.post<Map<String, dynamic>>(
        endPointURL: ApiKeys.verifyOtp,
        addToCache: false,
        header: {
          "x-client-device": "mobile",
          "x-client-ip": "mobile",
        },
        data: model.toJson(),
      );

      kLog("OTP Response Raw: $response");
      kLog("Last Response Status: ${_baseHttp.lastResponse?.statusCode}");

      if (response == null) {
        throw ServerException("Empty response from server");
      }

      return ResponseModel(
        message:
            response["message"]?.toString() ?? 'OTP verification successful',
        error: response["error"]?.toString(),
        statusCode: _baseHttp.lastResponse?.statusCode,
        data: response,
      );
    } on DioException catch (e) {
      kLog("DioError: ${e.message}");
      kLog("Response Data: ${e.response?.data}");
      kLog("Status Code: ${e.response?.statusCode}");

      return ResponseModel(
        message: e.response?.data['message']?.toString() ??
            e.message ??
            'OTP verification failed',
        error: e.response?.data['error']?.toString() ?? 'Unknown error',
        statusCode: e.response?.statusCode,
        data: e.response?.data,
      );
    } catch (e) {
      kLog("Unexpected error: $e");
      return ResponseModel(
        message: 'Unexpected error occurred',
        error: e.toString(),
        statusCode: 500,
        data: null,
      );
    }
  }
}
