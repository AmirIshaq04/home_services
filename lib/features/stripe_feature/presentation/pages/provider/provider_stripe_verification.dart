import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProviderStripeVerification extends StatelessWidget {
  const ProviderStripeVerification({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: CustomAppBar(
          backgrounColor: PrimaryColors.whiteColor,
          // leadingIcon: Icons.chevron_left,
          // onTap: () {
          //   Navigator.pop(context);
          // },
          // leadingIconColor: Color(0xffB8B8B8),
          // leadingText: "Back",
          // leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          //       fontSize: 16,
          //       color: Color(0xffB8B8B8),
          //     ),
        ),
        backgroundColor: PrimaryColors.whiteColor,
        body: Column(
          children: [
            const Gap(50),
            Expanded(
              child: _body(context),
            ),
            OrderStatusButton(
                onTap: () {
                  navigationService.to(name: Routes.STRIPEVERIFICATIONSUCCESS);
                },
                height: context.height * 0.065,
                text: "Start Verification",
                buttonColor: PrimaryColors.darkGreenColor),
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
