import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_account_link_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/repositories/stripe_feature_repository.dart';
import 'package:dartz/dartz.dart';

class StripeAccountLinkUsecase {
  final StripeFeatureRepository _featureRepository;

  StripeAccountLinkUsecase(this._featureRepository);

  Future<Either<ResponseModel, Failure>> call(
      StripeAccountLinkModel model) async {
    return await _featureRepository.stripeAccountLink(model);
  }
}
