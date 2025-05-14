import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/widgets/otp_form.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OtpScreen extends StatelessWidget {
  final bool isProfessional;
  final User user;
  const OtpScreen({super.key, this.isProfessional = false, required this.user});

  @override
  Widget build(BuildContext context) {
    debugPrint('OTP Screen - isProfessional: $isProfessional');
    debugPrint('OTP Screen - User: ${user.toJson()}');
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
                user.email!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 18,
                      color: Color(0xff12CCB7),
                    ),
              ),
              const Gap(20),
              OtpForm(
                isProfessional: isProfessional,
                email: user.email!,
              ),
            ],
          ).padding(
            EdgeInsets.symmetric(horizontal: 20, vertical: 0),
          ),
        ],
      ),
    );
  }
}
