import 'package:beatask_flutter/features/customer/data/models/add_review_service_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/add_review_service_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/add_review_service_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddReviewServiceCubit extends Cubit<AddReviewServiceState> {
  final AddReviewServiceUsecase _usecase;
  AddReviewServiceCubit(this._usecase) : super(AddReviewServiceInitial());

  Future<void> addServiceReview({
    required String userId,
    required String serviceId,
    required String review,
  }) async {
    emit(AddReviewServicLoading());
    try {
      final model = AddReviewServiceModel(
          review: review, serviceId: serviceId, userId: userId);
      final result = await _usecase.call(model);
      result.fold((response) {
        final String successMessage = response.data['message'];
        if (response.statusCode == 201 &&
            successMessage.contains("Review added successfully")) {
          emit(AddReviewServiceSuccess(
              review: review, serviceId: serviceId, userId: userId));
        } else {
          emit(AddReviewServicFailure(error: "Failed to Add review"));
        }
      }, (err) {
        emit(AddReviewServicFailure(error: err.message));
      });
    } catch (e) {
      emit(AddReviewServicFailure(error: e.toString()));
    }
  }
}
