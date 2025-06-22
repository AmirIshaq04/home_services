import 'package:beatask_flutter/features/customer/domain/usecases/get_all_services_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/get_all_services/get_all_services_state.dart';
import 'package:beatask_flutter/features/professional/data/models/home/get_services_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetAllServicesCubit extends Cubit<GetAllServicesState> {
  final GetAllServicesUsecase _usecase;
  GetAllServicesCubit(this._usecase) : super(GetAllServicesInitial());

  Future<void> getServices() async {
    try {
      final result = await _usecase.call();
      result.fold((response) {
        final jsonData = response.data;
        final isSucess = response.data['success'] == true;
        if (response.statusCode == 200 && isSucess) {
          final serviceModel = GetServicesModel.fromJson(jsonData);
          emit(GetAllServicesLoaded(services: serviceModel.data));
        } else {
          emit(GetAllServicesFailure(message: "Failed to load services"));
        }
      }, (err) {
        emit(GetAllServicesFailure(message: err.message));
      });
    } catch (e) {
      emit(GetAllServicesFailure(message: e.toString()));
    }
  }
}
