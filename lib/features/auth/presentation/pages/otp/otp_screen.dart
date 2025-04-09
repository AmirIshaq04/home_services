import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/widgets/otp_form.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _body(context),
    );
  }

  Widget _body(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ImageView(Assets.images.main.forgotPasswordHeader.path),
          Gap(70),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Enter OTP",
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontSize: 30, color: Color(0xff2A2A2A)),
              ),
              const Gap(10),
              Text(
                "Enter 6 Digit OTP Code send to your",
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontSize: 18, color: Color(0xff2A2A2A)),
              ),
              Text(
                "xyz@gmail.com",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 18,
                      color: Color(0xff12CCB7),
                    ),
              ),
              const Gap(20),
              OtpForm(),
              ButtonWidget(
                borderRadius: 31,
                color: Color(0xff12CCB7),
                label: "Verify",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 18,
                    ),
                onTap: () {
                  navigationService.to(name: Routes.OTPSUCCESS);
                },
              ),
              const Gap(
                20,
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Resend Code ",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 14,
                            color: Color(0xff1E1E1E),
                          ),
                    ),
                    TextSpan(
                      text: "0:30",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 14,
                            color: Color(0xff12CCB7),
                          ),
                    ),
                  ],
                ),
              ).center()
            ],
          ).padding(
            EdgeInsets.symmetric(horizontal: 20, vertical: 0),
          ),
        ],
      ),
    );
  }
}
