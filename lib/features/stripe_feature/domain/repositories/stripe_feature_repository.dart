import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/capture_payment_models.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_payment_intent_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_subscription_model.dart';
import 'package:beatask_flutter/features/customer/data/models/instant_booking_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_account_link_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_create_account_model.dart';
import 'package:dartz/dartz.dart';

abstract class StripeFeatureRepository {
  Future<Either<StripeCreateAccountModel, Failure>> creatingStripeAccount(
      StripeCreateAccountModel model);
  Future<Either<ResponseModel, Failure>> stripeAccountLink(
      StripeAccountLinkModel model);
  Future<Either<ResponseModel, Failure>> createSubscription(
      CreateSubscriptionModel model);
  Future<Either<ResponseModel, Failure>> createPaymentIntent(
      CreatePaymentIntentModel model);
  Future<Either<ResponseModel, Failure>> releasePayment(
      CapturePaymentModels model);
    
}
