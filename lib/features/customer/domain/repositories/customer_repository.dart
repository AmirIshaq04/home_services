import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/data/models/add_ratings_reviews_service_model.dart';
import 'package:beatask_flutter/features/customer/data/models/add_review_service_model.dart';
import 'package:beatask_flutter/features/customer/data/models/calendar_booking_model.dart';
import 'package:beatask_flutter/features/customer/data/models/create_jobs_model.dart';
import 'package:beatask_flutter/features/customer/data/models/instant_booking_model.dart';
import 'package:beatask_flutter/features/customer/data/models/recurring/recurring_booking_model.dart';
import 'package:dartz/dartz.dart';

///write all local/remote api function signatures here
abstract class CustomerRepository {
  Future<Either<ResponseModel, Failure>> createJobs(CreateJobsModel model);
  Future<Either<ResponseModel, Failure>> addServiceReview(
      AddReviewServiceModel model);
  Future<Either<ResponseModel, Failure>> showCategories();
  Future<Either<ResponseModel, Failure>> getServices();
  Future<Either<ResponseModel, Failure>> getRatingsService(String serviceId);
  Future<Either<ResponseModel, Failure>> getReviewsService(String serviceId);
  Future<Either<ResponseModel, Failure>> addServicesRatingsReviews(
      AddRatingsReviewsServiceModel model);
  Future<Either<ResponseModel, Failure>> createInstantBooking(
      InstantBookingModel model);
  Future<Either<ResponseModel, Failure>> createCalendarBooking(
      CalendarBookingModel model);
  Future<Either<ResponseModel, Failure>> createRecurringBooking(
      RecurringBookingModel model);
}
