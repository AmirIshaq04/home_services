import 'dart:convert';
import 'package:beatask_flutter/core/common/constants/api_strings.dart';
import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/capture_payment_models.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_payment_intent_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_subscription_model.dart';
import 'package:beatask_flutter/features/customer/data/models/instant_booking_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_account_link_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_create_account_model.dart';
import 'package:dio/dio.dart';

class StripeDatasource {
  final BaseHttp _baseHttp;
  StripeDatasource(this._baseHttp);

 

  Future<ResponseModel> releasePayment(CapturePaymentModels model) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.capturePayment,
        data: {
          "paymentIntentId": model.paymentIntentId,
        },
      );
      kLog("Raw API response: $response");

      final decodedResponse =
          response is String ? json.decode(response) : response;

      final dioResponse = _baseHttp.lastResponse;

      kLog("Decoded API response: $decodedResponse");

      return ResponseModel(
        message: decodedResponse['message'] ?? '',
        error: decodedResponse["error"]?.toString(),
        statusCode: dioResponse?.statusCode,
        data: decodedResponse,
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
    } catch (e) {
      kLog("Unexpected Exception: $e");
      rethrow;
    }
  }

//
  Future<ResponseModel> createPaymentIntent(
      CreatePaymentIntentModel model) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.createPaymentIntent,
        data: {
          "amount": model.amount,
          "userId": model.userId,
          "providerId": model.providerId,
          "paymentMethodId": model.paymentMethodId,
          "serviceId": model.serviceId,
        },
      );
      kLog("Raw API response: $response");

      final decodedResponse =
          response is String ? json.decode(response) : response;

      final dioResponse = _baseHttp.lastResponse;

      kLog("Decoded API response: $decodedResponse");

      return ResponseModel(
        message: decodedResponse['message'] ?? '',
        error: decodedResponse["error"]?.toString(),
        statusCode: dioResponse?.statusCode,
        data: decodedResponse,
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
    } catch (e) {
      kLog("Unexpected Exception: $e");
      rethrow;
    }
  }

  Future<ResponseModel> createSubscription(
      CreateSubscriptionModel model) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.createSubscription,
        data: {
          "userId": model.userId,
          "plan": model.plan,
          "paymentMethodId": model.paymentMethodId,
        },
      );
      kLog("Raw API response: $response");

      final decodedResponse =
          response is String ? json.decode(response) : response;

      final dioResponse = _baseHttp.lastResponse;

      kLog("Decoded API response: $decodedResponse");

      return ResponseModel(
        message: decodedResponse['message'] ?? '',
        error: decodedResponse["error"]?.toString(),
        statusCode: dioResponse?.statusCode,
        data: decodedResponse,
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
    } catch (e) {
      kLog("Unexpected Exception: $e");
      rethrow;
    }
  }

//

  Future<StripeCreateAccountModel> createStripeAccount(String userId) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.createStripeAccount,
        data: {"userId": userId},
      );

      final decode = response is String ? json.decode(response) : response;
      return StripeCreateAccountModel.fromJson(decode);
    } on DioException catch (e) {
      throw ServerException(e.toString());
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseModel> stripeAccountLink(StripeAccountLinkModel model) async {
    try {
      kLog("🔼 Sending to API (userId): ${model.userId}");

      final response = await _baseHttp.post(
        endPointURL: ApiKeys.stripeAccountLink,
        data: {"userId": model.userId},
      );
      kLog("Raw API response: $response");

      final decodedResponse =
          response is String ? json.decode(response) : response;

      final dioResponse = _baseHttp.lastResponse;

      kLog("Decoded API response: $decodedResponse");

      return ResponseModel(
        message: decodedResponse['message'] ?? '',
        error: decodedResponse["error"]?.toString(),
        statusCode: dioResponse?.statusCode,
        data: decodedResponse,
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
    } catch (e) {
      kLog("Unexpected Exception: $e");
      rethrow;
    }
  }

//
}
