import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/data/datasources/customer_datasource.dart';
import 'package:beatask_flutter/features/customer/data/models/add_ratings_reviews_service_model.dart';
import 'package:beatask_flutter/features/customer/data/models/add_review_service_model.dart';
import 'package:beatask_flutter/features/customer/data/models/calendar_booking_model.dart';
import 'package:beatask_flutter/features/customer/data/models/create_jobs_model.dart';
import 'package:beatask_flutter/features/customer/data/models/instant_booking_model.dart';
import 'package:beatask_flutter/features/customer/data/models/recurring/recurring_booking_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class CustomerRepositoriesImpl extends CustomerRepository {
  final CustomerDatasource _customerDatasource;
  CustomerRepositoriesImpl(this._customerDatasource);

  @override
  Future<Either<ResponseModel, Failure>> createRecurringBooking(
      RecurringBookingModel model) async {
    try {
      final response = await _customerDatasource.createRecurringBooking(model);
      return Left(response);
    } catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> createCalendarBooking(
      CalendarBookingModel model) async {
    try {
      final response = await _customerDatasource.createCalendarBooking(model);
      return Left(response);
    } catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> createInstantBooking(
      InstantBookingModel model) async {
    try {
      final response = await _customerDatasource.createInstantBooking(model);
      return Left(response);
    } catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> createJobs(
      CreateJobsModel model) async {
    try {
      final response = await _customerDatasource.createJobs(model);
      return Left(response);
    } on ServerException catch (e) {
      return right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> showCategories() async {
    try {
      final response = await _customerDatasource.showCategories();
      return Left(response);
    } on ServerException catch (e) {
      return right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> getRatingsService(
      String serviceId) async {
    try {
      final response = await _customerDatasource.getRatingsService(serviceId);
      return Left(response);
    } on ServerException catch (e) {
      return right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> addServicesRatingsReviews(
      AddRatingsReviewsServiceModel model) async {
    try {
      final response =
          await _customerDatasource.addServiceRatingsReviews(model);
      return Left(response);
    } on ServerException catch (e) {
      return right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> getReviewsService(
      String serviceId) async {
    try {
      final response = await _customerDatasource.geReviewsService(serviceId);
      return Left(response);
    } on ServerException catch (e) {
      return right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> addServiceReview(
      AddReviewServiceModel model) async {
    try {
      final response = await _customerDatasource.addServiceReview(model);
      return Left(response);
    } on ServerException catch (e) {
      return right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> getServices() async {
    try {
      final response = await _customerDatasource.getServices();
      return Left(response);
    } on ServerException catch (e) {
      return right(ServerFailure(e.toString()));
    }
  }

  //
}
