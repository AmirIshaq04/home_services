import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/capture_payment_models.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/repositories/stripe_feature_repository.dart';
import 'package:dartz/dartz.dart';

class ReleasePaymentUsecase {
  final StripeFeatureRepository _featureRepository;

  ReleasePaymentUsecase(this._featureRepository);

  Future<Either<ResponseModel, Failure>> call(
      CapturePaymentModels model) async {
    return await _featureRepository.releasePayment(model);
  }
}
