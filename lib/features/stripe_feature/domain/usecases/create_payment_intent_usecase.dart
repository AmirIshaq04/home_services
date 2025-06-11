import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_payment_intent_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/repositories/stripe_feature_repository.dart';
import 'package:dartz/dartz.dart';

class CreatePaymentIntentUsecase {
  final StripeFeatureRepository _featureRepository;

  CreatePaymentIntentUsecase(this._featureRepository);

  Future<Either<ResponseModel, Failure>> call(
      CreatePaymentIntentModel model) async {
    return await _featureRepository.createPaymentIntent(model);
  }
}
