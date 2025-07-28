import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/api_strings.dart';
import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/customer/data/models/add_ratings_reviews_service_model.dart';
import 'package:beatask_flutter/features/customer/data/models/add_review_service_model.dart';
import 'package:beatask_flutter/features/customer/data/models/calendar_booking_model.dart';
import 'package:beatask_flutter/features/customer/data/models/create_jobs_model.dart';
import 'package:beatask_flutter/features/customer/data/models/instant_booking_model.dart';
import 'package:beatask_flutter/features/customer/data/models/recurring/recurring_booking_model.dart';
import 'package:dio/dio.dart';

///signature of all api events here
class CustomerDatasource {
  final BaseHttp _baseHttp;
  CustomerDatasource(this._baseHttp);

  Future<ResponseModel> createRecurringBooking(
      RecurringBookingModel model) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.recurringBooking,
        data: model.toJson(),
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

  Future<ResponseModel> createCalendarBooking(
      CalendarBookingModel model) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.calendarBooking,
        data: model.toJson(),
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

  Future<ResponseModel> createInstantBooking(InstantBookingModel model) async {
    kLog("🔼 Sending to API booking: ${model.toJson()}");
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.instantBooking,
        data: model.toJson(),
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
      kLog("DioException occurred!");
      kLog("Status Code: ${e.response?.statusCode}");
      kLog("Response Data: ${e.response?.data}");
      kLog("Request Data: ${e.requestOptions.data}");
      kLog("Request Path: ${e.requestOptions.path}");
      kLog("Error Message: ${e.message}");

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

  Future<ResponseModel> createJobs(CreateJobsModel model) async {
    try {
      kLog("Sending job creation request with data: ${model.toJson()}");
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.createJob,
        addToCache: false,
        data: model.toJson(),
      );
      final decodedReponse =
          response is String ? json.decode(response) : response;
      final dioResponse = _baseHttp.lastResponse;
      return ResponseModel(
        data: dioResponse?.data,
        statusCode: dioResponse?.statusCode,
        message: decodedReponse['message'],
        error: decodedReponse['error'],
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
    } catch (e, stackTrace) {
      kLog("Unexpected error in createJobs: $e");
      kLog("StackTrace:\n$stackTrace");
      throw ServerException("Unexpected error: $e");
    }
  }

  Future<ResponseModel> showCategories() async {
    try {
      final response = await _baseHttp.get(
        endPointURL: ApiKeys.showAllCategories,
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

  Future<ResponseModel> getRatingsService(String serviceId) async {
    try {
      final response = await _baseHttp.get(
        endPointURL: "${ApiKeys.getServiceRating}/$serviceId",
        addToCache: false,
      );
      // final decodedResponse =
      //     response is String ? json.decode(response) : response;
      final dioResponse = _baseHttp.lastResponse;
      kLog("status Code${dioResponse?.statusCode}");
      kLog("Api response$response");
      return ResponseModel(
        message: null,
        error: null,
        statusCode: dioResponse?.statusCode,
        data: dioResponse?.data,
      );
    } on DioException catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<ResponseModel> addServiceRatingsReviews(
      AddRatingsReviewsServiceModel model) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.addRatingsReviews,
        addToCache: false,
        data: model.toJson(),
      );
      final decodedReponse =
          response is String ? json.decode(response) : response;
      final dioResponse = _baseHttp.lastResponse;
      kLog("status Code${dioResponse?.statusCode}");
      kLog("Api response$response");
      return ResponseModel(
        data: dioResponse?.data,
        statusCode: dioResponse?.statusCode,
        message: decodedReponse['message'],
        error: decodedReponse['error'],
      );
    } on DioException catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<ResponseModel> geReviewsService(String serviceId) async {
    try {
      final response = await _baseHttp.get(
        endPointURL: "${ApiKeys.getServicesReviews}/$serviceId",
        addToCache: false,
      );
      // final decodedResponse =
      //     response is String ? json.decode(response) : response;
      final dioResponse = _baseHttp.lastResponse;
      kLog("status Code${dioResponse?.statusCode}");
      kLog("Api response$response");
      return ResponseModel(
        message: null,
        error: null,
        statusCode: dioResponse?.statusCode,
        data: dioResponse?.data,
      );
    } on DioException catch (e) {
      throw ServerException(e.toString());
    }
  }

  Future<ResponseModel> addServiceReview(AddReviewServiceModel model) async {
    try {
      final response = await _baseHttp.post(
        endPointURL: ApiKeys.addYourReview,
        addToCache: false,
        data: model.toJson(),
      );
      final decodedReponse =
          response is String ? json.decode(response) : response;
      final dioResponse = _baseHttp.lastResponse;
      kLog("status Code${dioResponse?.statusCode}");
      kLog("Api response$response");
      return ResponseModel(
        data: dioResponse?.data,
        statusCode: dioResponse?.statusCode,
        message: decodedReponse['message'],
        error: decodedReponse['error'],
      );
    } on DioException catch (e) {
      throw ServerException(e.toString());
    }
  }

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

  //
}
