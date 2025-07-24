import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class StripeVerificationSuccess extends StatefulWidget {
  const StripeVerificationSuccess({super.key});

  @override
  State<StripeVerificationSuccess> createState() =>
      _StripeVerificationSuccessState();
}

class _StripeVerificationSuccessState extends State<StripeVerificationSuccess> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2), () {
      navigationService.to(name: Routes.PROFESSIONALNAVBAR);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: PrimaryColors.whiteColor,
        body: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ImageView(
                      Assets.images.professional.checkStripe.path,
                      height: context.height * 0.23,
                    ),
                    const Gap(30),
                    Text(
                      "Verification successful",
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontSize: 28, color: PrimaryColors.darkGreenColor),
                    ),
                    const Gap(10),
                    Text(
                      textAlign: TextAlign.center,
                      "Your account is now fully active.",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 16,
                            color: PrimaryColors.lightBlack,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ).padding(
          EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
        ));
  }
}
