import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/datasources/stripe_datasource.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/capture_payment_models.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_payment_intent_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_subscription_model.dart';
import 'package:beatask_flutter/features/customer/data/models/instant_booking_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_account_link_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_create_account_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/repositories/stripe_feature_repository.dart';
import 'package:dartz/dartz.dart';

class StripeFeatureRepositoriesImpl extends StripeFeatureRepository {
  final StripeDatasource _stripeDatasource;
  StripeFeatureRepositoriesImpl(this._stripeDatasource);

//

 

  @override
  Future<Either<ResponseModel, Failure>> releasePayment(
      CapturePaymentModels model) async {
    try {
      final response = await _stripeDatasource.releasePayment(model);
      return Left(response);
    } catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

//
  @override
  Future<Either<ResponseModel, Failure>> createPaymentIntent(
      CreatePaymentIntentModel model) async {
    try {
      final response = await _stripeDatasource.createPaymentIntent(model);
      return Left(response);
    } catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> createSubscription(
      CreateSubscriptionModel model) async {
    try {
      final response = await _stripeDatasource.createSubscription(model);
      return Left(response);
    } catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<StripeCreateAccountModel, Failure>> creatingStripeAccount(
      StripeCreateAccountModel model) async {
    try {
      final response =
          await _stripeDatasource.createStripeAccount(model.userId);
      return Left(response);
    } catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<ResponseModel, Failure>> stripeAccountLink(
      StripeAccountLinkModel model) async {
    try {
      final response = await _stripeDatasource.stripeAccountLink(model);
      return Left(response);
    } catch (e) {
      return Right(ServerFailure(e.toString()));
    }
  }
}
