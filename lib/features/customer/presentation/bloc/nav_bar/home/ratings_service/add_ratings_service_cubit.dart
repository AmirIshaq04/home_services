import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/customer/data/models/add_ratings_service_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/add_ratings_service_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/ratings_service/add_ratings_service_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddRatingsServiceCubit extends Cubit<AddRatingsServiceState> {
  final AddRatingsServiceUse _usecase;
  AddRatingsServiceCubit(this._usecase) : super(AddRatingsServiceInitial());

  Future<void> addRatingsService({
    required String userId,
    required String serviceId,
    required double ratings,
  }) async {
    try {
      final model = AddRatingsServiceModel(
          ratings: ratings, serviceId: serviceId, userId: userId);
      final result = await _usecase.call(model);
      result.fold((response) {
        final String successMessage = response.data['message'];
        if (response.statusCode == 201 &&
            successMessage.contains("Rating added successfully")) {
          toast("Thanks for rating!");
          emit(AddRatingsServiceSuccess(
              ratings: ratings, serviceId: serviceId, userId: userId));
        } else {
          emit(AddRatingsServiceFailure(error: "Failed to Add rating"));
        }
      }, (err) {
        emit(AddRatingsServiceFailure(error: err.message));
      });
    } catch (e) {
      emit(AddRatingsServiceFailure(error: e.toString()));
    }
  }
}
