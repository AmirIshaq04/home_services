import 'package:beatask_flutter/features/customer/data/models/get_ratings_service_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/get_ratings_service_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/ratings_reviews_service/get_ratings_service_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetRatingsServiceCubit extends Cubit<GetRatingsServiceState> {
  final GetRatingsServiceUsecase _usecase;
  GetRatingsServiceCubit(this._usecase) : super(GetRatingsServiceInitial());

  Future<void> getRatingsService({
    required String serviceId,
  }) async {
    try {
      final result = await _usecase.call(serviceId);

      result.fold((response) {
        final rawList = response.data as List;
        if (response.statusCode == 200 && response.data != null) {
          final data =
              rawList.map((e) => GetRatingsServiceModel.fromJson(e)).toList();
          emit(GetRatingsServiceSuccess(
            serviceId: serviceId,
            ratings: data,
          ));
        } else {
          emit(GetRatingsServiceFailure(error: "Failed to get ratings"));
        }
      }, (err) {
        emit(GetRatingsServiceFailure(error: err.message));
      });
    } catch (e) {
      emit(GetRatingsServiceFailure(error: e.toString()));
    }
  }
}
