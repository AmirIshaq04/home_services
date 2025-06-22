import 'package:beatask_flutter/features/professional/data/models/home/get_services_model.dart';
import 'package:beatask_flutter/features/professional/domain/usecases/get_services_usecase.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/get_services/get_services_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetServicesCubit extends Cubit<GetServicesState> {
  final GetServicesUsecase _usecase;
  GetServicesCubit(this._usecase) : super(GetServicesInitial());

  Future<void> getServices() async {
    try {
      final result = await _usecase.call();
      result.fold((response) {
        final jsonData = response.data;
        final isSucess = response.data['success'] == true;
        if (response.statusCode == 200 && isSucess) {
          final serviceModel = GetServicesModel.fromJson(jsonData);
   print("Loaded");
          emit(GetServicesLoaded(services: serviceModel.data));
       
        } else {
          emit(GetServicesFailure(message: "Failed to load services"));
        }
      }, (err) {
        emit(GetServicesFailure(message: err.message));
      });
    } catch (e) {
      emit(GetServicesFailure(message: e.toString()));
    }
  }
}
