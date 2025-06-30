import 'package:beatask_flutter/features/customer/data/models/get_reviews_service_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/get_reviews_service_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/get_reviews_service_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetReviewsServiceCubit extends Cubit<GetReviewsServiceState> {
  final GetReviewsServiceUsecase _usecase;
  GetReviewsServiceCubit(this._usecase) : super(GetReviewServiceInitial());

  Future<void> getServiceReview({
    required String serviceId,
    bool showLoader = true,
  }) async {
    if (showLoader) {
      emit(GetReviewServicLoading());
    }
    try {
      final result = await _usecase.call(serviceId);

      result.fold((response) {
        final rawList = response.data as List;
        if (response.statusCode == 200 && response.data != null) {
          final data =
              rawList.map((e) => GetReviewsServiceModel.fromJson(e)).toList();
          emit(GetReviewServiceSuccess(
            serviceId: serviceId,
            reviews: data,
          ));
        } else {
          emit(GetReviewServicFailure(error: "Failed to get review"));
        }
      }, (err) {
        emit(GetReviewServicFailure(error: err.message));
      });
    } catch (e) {
      emit(GetReviewServicFailure(error: e.toString()));
    }
  }
}
