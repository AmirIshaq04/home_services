import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/otp/otp_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/otp/otp_cubit_state.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:pinput/pinput.dart';

class OtpForm extends StatefulWidget {
  final bool isProvider;
  final String email;

  const OtpForm({super.key, required this.isProvider, required this.email});

  @override
  State<OtpForm> createState() => _OtpFormState();
}

class _OtpFormState extends State<OtpForm> {
  String otp = "";

  final defaultPinTheme = PinTheme(
    width: 100,
    height: 50,
    textStyle: const TextStyle(
      fontSize: 20,
      color: Color.fromRGBO(30, 60, 87, 1),
      fontWeight: FontWeight.w600,
    ),
    decoration: BoxDecoration(
      border: Border.all(color: Color(0xffE8E8E8)),
      borderRadius: AppBorderRadius.BORDER_RADIUS_9,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Pinput(
          defaultPinTheme: defaultPinTheme,
          length: 6,
          onChanged: (val) {
            otp = val;
            context.read<OtpCubit>().onOtpChanged(val);
          },
        ),
        const Gap(120),
        BlocBuilder<OtpCubit, OtpState>(
          builder: (context, state) {
            bool isOtpValid = false;
            bool isLoading = false;

            if (state is OtpStateSuccess) {
              isOtpValid = state.isOtpValid;
            } else if (state is OtpStateLoading) {
              isLoading = true;
              isOtpValid = true;
            }

            return AbsorbPointer(
              absorbing: !isOtpValid || isLoading,
              child: ButtonWidget(
                borderRadius: 31,
                color: isOtpValid
                    ? PrimaryColors.darkGreenColor
                    : PrimaryColors.disableButtonColor,
                label: "Verify",
                isLoading: isLoading,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 18,
                    ),
                onTap: () {
                  context.read<OtpCubit>().verifyOTP(
                        email: widget.email,
                        otp: otp,
                        isProvider: widget.isProvider,
                      );
                },
              ),
            );
          },
        ),
        const Gap(20),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Resend Code ",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 14,
                      color: const Color(0xff1E1E1E),
                    ),
              ),
              TextSpan(
                text: "0:30",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 14,
                      color: const Color(0xff12CCB7),
                    ),
              ),
            ],
          ),
        ).center()
      ],
    );
  }
}
