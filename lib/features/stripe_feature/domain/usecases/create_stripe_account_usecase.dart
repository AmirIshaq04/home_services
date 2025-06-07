import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_create_account_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/repositories/stripe_feature_repository.dart';
import 'package:dartz/dartz.dart';

class CreateStripeAccountUsecase {
  final StripeFeatureRepository _featureRepository;

  CreateStripeAccountUsecase(this._featureRepository);

  Future<Either<StripeCreateAccountModel, Failure>> call(
      StripeCreateAccountModel model) async {
    return await _featureRepository.creatingStripeAccount(model);
  }
}
