import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/customer/data/models/add_ratings_reviews_service_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/add_ratings_reviews_service_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/ratings_reviews_service/add_ratings_reviews__service_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddRatingsReviewsServiceCubit
    extends Cubit<AddRatingsReviewsServiceState> {
  final AddRatingsReviewsServiceUsecase _usecase;
  AddRatingsReviewsServiceCubit(this._usecase)
      : super(AddRatingsReviewsServiceInitial());

  Future<void> addRatingsService({
    required String userId,
    required String serviceId,
    required double ratings,
    required String providerId,
    required String comment,
    required String photo,
    required List<String> highlights,
  }) async {
    try {
      final model = AddRatingsReviewsServiceModel(
          comment: comment,
          highlights: highlights,
          photo: photo,
          providerId: providerId,
          rating: ratings,
          serviceId: serviceId,
          userId: userId);
      final result = await _usecase.call(model);
      result.fold((response) {
        final String successMessage = response.data['message'];
        if (response.statusCode == 201 &&
            successMessage.contains("Rating added successfully")) {
          toast("Thanks for rating!");
          emit(AddRatingsReviewsServiceSuccess(
              ratings: ratings, serviceId: serviceId, userId: userId));
        } else {
          emit(AddRatingsReviewsServiceFailure(error: "Failed to Add rating"));
        }
      }, (err) {
        emit(AddRatingsReviewsServiceFailure(error: err.message));
      });
    } catch (e) {
      emit(AddRatingsReviewsServiceFailure(error: e.toString()));
    }
  }
}
