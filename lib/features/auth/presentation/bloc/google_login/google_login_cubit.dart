import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/google_auth_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/google_signin_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/google_login/google_login_state.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleLoginCubit extends Cubit<GoogleLoginState> {
  final GoogleLoginUseCase _googleLoginUseCase;
  GoogleLoginCubit(this._googleLoginUseCase)
      : super(GoogleLoginState(idToken: ""));

  Future<void> googleSignIn() async {
    final progress = ProgressHUD.of(navigationService.context);
    try {
      final List<ConnectivityResult> connectivityResult =
          await Connectivity().checkConnectivity();

      if (connectivityResult.contains(ConnectivityResult.none)) {
        toast(
            "No internet connection. Please connect to the internet and try again.");
        return;
      }
      final GoogleSignIn googleSignIn = GoogleSignIn(
          scopes: ['email', 'profile'],
          serverClientId:
              '79045654913-td8uafagns9qec8hijf8g22rm0q2rssu.apps.googleusercontent.com');
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        return;
      }
      progress?.show();
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final String? idToken = googleAuth.idToken;
      if (idToken == null) {
        toast("Failed to login, Please try again");
        return;
      }

      final result = await _googleLoginUseCase
          .call(GoogleAuthRequestModel(idToken: idToken));
      progress?.dismiss();
      result.fold(
        (response) {
          if (response.statusCode == 200) {
            toast(response.message.toString());
            navigationService.to(name: Routes.CREATEPROFILESCREEN);
          } else {
            toast(response.error.toString());
          }
        },
        (err) {
          toast(err.message.toString());
        },
      );
    } catch (e) {
      progress?.dismiss();
      kLog("Google Sign-In error: $e");
      toast("Something went wrong. Please try again.");
    }
  }
}
