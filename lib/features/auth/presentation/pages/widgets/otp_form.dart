import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:pinput/pinput.dart';

class OtpForm extends StatelessWidget {
  // final bool isCompany;
  //final String email;
  String otp = "";
  final defaultPinTheme = PinTheme(
    width: 100,
    height: 50,
    textStyle: const TextStyle(
        fontSize: 20,
        color: Color.fromRGBO(30, 60, 87, 1),
        fontWeight: FontWeight.w600),
    decoration: BoxDecoration(
      border: Border.all(
        color: Color(0xffE8E8E8),
      ),
      borderRadius: AppBorderRadius.BORDER_RADIUS_9,
    ),
  );
  OtpForm({
    super.key,
    //required this.isCompany,

    //required this.email
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Pinput(
          defaultPinTheme: defaultPinTheme,
          length: 6,
          onCompleted: (val) => otp = val,
        ),
        const Gap(33),

        const Gap(46),
        ButtonWidget(
          label: "Verify",
          onTap: () {},
        ),
        // OutlineButtonWidget(
        //   label: Strings.confirmOtp,
        //   width: MediaQuery.of(context).size.width,
        //   trailing: null,
        //   onTap: () {
        //     context
        //         .read<OtpVerifyEmailCubit>()
        //         .verifyOTP(email: email, otp: otp);
        //     // context
        //     //     .read<OtpCubit>()
        //     //     .verifyOTP(isCompany: isCompany, email: email, otp: otp);
        //   },
        // ),
      ],
    );
  }
}
