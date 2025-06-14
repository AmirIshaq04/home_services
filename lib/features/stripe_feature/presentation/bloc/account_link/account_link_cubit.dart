import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_account_link_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/stripe_account_link_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/account_link/account_link_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class AccountLinkCubit extends Cubit<AccountLinkState> {
  final StripeAccountLinkUsecase _usecase;
  AccountLinkCubit(this._usecase) : super((AccountLinkInitial()));

  Future<String?> accountLink({required String userId}) async {
    try {
      emit(AccountLinkLoading());
      kLog(" Sending userId: $userId");
      final model = StripeAccountLinkModel(userId: userId);
      final result = await _usecase.call(model);

      final url = result.fold<String?>(
        (response) {
          final url = response.data['url'];
          if (url != null && url is String && url.isNotEmpty) {
            kLog("Here is the url$url");
            emit(AccountLinkSuccess(url));
            return url;
          }
          return null;
        },
        (err) {
          kLog(err.message);
          emit(AccountLinkFailure(err.message.toString()));
          return null;
        },
      );

      return url;
    } catch (e) {
      kLog("e$e");
      emit(AccountLinkFailure(e.toString()));
      return null;
    }
  }

  Future<void> openStripeOnboarding(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    kLog("Launching Stripe URL: $uri");
    if (await canLaunchUrl(uri)) {
      final launched =
          await launchUrl(uri, mode: LaunchMode.externalApplication);
      kLog("Launched: $launched");
    } else {
      kLog('Cannot launch URL: $url');
      emit(AccountLinkFailure("Cannot launch Stripe URL"));
    }
  }
}
