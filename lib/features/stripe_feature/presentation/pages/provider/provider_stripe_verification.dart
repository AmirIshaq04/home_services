import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/account_link/account_link_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/stripe_feature/stripe_feature_cubit.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:gap/gap.dart';

class ProviderStripeVerification extends StatefulWidget {
  const ProviderStripeVerification({super.key});

  @override
  State<ProviderStripeVerification> createState() =>
      _ProviderStripeVerificationState();
}

class _ProviderStripeVerificationState
    extends State<ProviderStripeVerification> {
  @override
  Widget build(BuildContext context) {
    return ProgressHUD(
      backgroundColor: PrimaryColors.lightDark,
      indicatorColor: PrimaryColors.darkGreenColor,
      textStyle: TextStyle(
        color: PrimaryColors.whiteColor,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      child: Builder(
        builder: (context) {
          final progress = ProgressHUD.of(context);
          final accountlinkCubit = context.read<AccountLinkCubit>();

          return PopScope(
            canPop: false,
            child: Scaffold(
              appBar: CustomAppBar(
                backgrounColor: PrimaryColors.whiteColor,
              ),
              backgroundColor: PrimaryColors.whiteColor,
              body: Column(
                children: [
                  const Gap(50),
                  Expanded(
                    child: _body(context),
                  ),
                  OrderStatusButton(
                    onTap: () async {
                      // const redirectingText = "Redirecting to Stripe...";
                      progress?.show();

                      await context
                          .read<StripeFeatureCubit>()
                          .createStripeAccount();

                      final url = await accountlinkCubit.accountLink();

                      progress?.dismiss();

                      debugPrint("Stripe Onboarding URL returned: $url");
                      if (!mounted) return;

                      if (url != null) {
                        await accountlinkCubit.openStripeOnboarding(
                            context, url);
                      } else {
                        kLog("URL is null. Something went wrong.");
                      }
                    },
                    height: context.height * 0.065,
                    text: "Start Verification",
                    buttonColor: PrimaryColors.darkGreenColor,
                  ),
                  const Gap(10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Verification is securely handled by",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 15,
                              color: PrimaryColors.lightBlack,
                            ),
                      ),
                      const Gap(5),
                      ImageView(
                        Assets.images.professional.stripeText.path,
                        height: context.height * 0.02,
                      ),
                    ],
                  ).padding(
                    EdgeInsets.symmetric(horizontal: 15.0),
                  ),
                  const Gap(30),
                ],
              ).padding(
                EdgeInsets.symmetric(horizontal: 15.0),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: ImageView(
            Assets.images.professional.cloud.path,
            height: context.height * 0.2,
          ),
        ),
        const Gap(20),
        Text(
          "Verification Required",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontSize: 27,
                color: PrimaryColors.darkGreenColor,
              ),
        ),
        const Gap(10),
        Text(
          textAlign: TextAlign.center,
          "To start receiving payments as a Service Provider, please complete a secure verification through Stripe.",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 18,
                color: PrimaryColors.greyBlackColor,
                height: 1.5,
              ),
        ).center(),
      ],
    );
  }
}
