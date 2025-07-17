import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PasswordUpdated extends StatelessWidget {
  const PasswordUpdated({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      body: Column(
        children: [
          Spacer(),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ImageView(
                  Assets.images.userProfile.otpSuccessP.path,
                  height: context.height * 0.23,
                ),
                const Gap(30),
                Text(
                  "Password Updated",
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontSize: 30, color: PrimaryColors.darkGreenColor),
                ),
                const Gap(15),
                ImageView(
                  Assets.images.main.check.path,
                  height: context.height * 0.08,
                ),
              ],
            ),
          ),
          Spacer(),
          OrderStatusButton(
            height: context.height * 0.065,
            onTap: () {
              navigationService.to(name: Routes.LOGINSCREEN);
            },
            text: "Login",
            textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 18,
                  color: PrimaryColors.whiteColor,
                ),
            buttonColor: PrimaryColors.darkGreenColor,
          ),
        ],
      ).padding(
        EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
      ),
    );
  }
}
