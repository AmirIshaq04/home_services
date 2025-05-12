import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/otp_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/otp/otp_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class OtpCubit extends Cubit<OtpCubitState> {
  final VerifyOtpUsecases _verifyOtpUsecases;
  OtpCubit(this._verifyOtpUsecases) : super(OtpCubitState());

  // sendOTP(String email) async {
  //   final progress = ProgressHUD.of(navigationService.context);
  //   progress?.show();
  //   final OtpRequestModel model = OtpRequestModel(email: email);
  //   final result = await _verifyOtpUsecases.call(model);
  // }

  verifyOTP({
    required bool isProfessional,
    required String email,
    required String otp,
  }) async {
    final progress = ProgressHUD.of(navigationService.context);
    progress?.show();
    final OtpRequestModel model = OtpRequestModel(email: email, otp: otp);
    final result = await _verifyOtpUsecases.call(model);
    result.fold((response) {
      progress?.dismiss();
      print("otp responce$response");
      print("otp responce${response.data}");
      if (response.statusCode.toString() == '201') {
        print("Success! Navigating...");
  print("Response Data: ${response.data}");
  navigationService.replaceAll(name: Routes.CUSTOMERNAVBAR);
        //StorageService.saveValue(StorageKeys.user, response.data);
        // if (isProfessional) {
        //   navigationService.replaceAll(name: Routes.UPLOADDOCUMENTS);
        // } else {
        //   navigationService.replaceAll(name: Routes.CUSTOMERNAVBAR);
        // }
      } else {
        toast(response.message);
      }
    }, (error) {
      progress?.dismiss();
      toast(error.message);
    });
  }
}
