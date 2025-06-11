import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_subscription_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/repositories/stripe_feature_repository.dart';
import 'package:dartz/dartz.dart';

class CreateSubscriptionUsecase {
  final StripeFeatureRepository _featureRepository;

  CreateSubscriptionUsecase(this._featureRepository);

  Future<Either<ResponseModel, Failure>> call(
      CreateSubscriptionModel model) async {
    return await _featureRepository.createSubscription(model);
  }
}
