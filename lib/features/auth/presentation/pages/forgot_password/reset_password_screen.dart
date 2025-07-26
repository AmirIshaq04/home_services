import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/reset_password/reset_password_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/reset_password/reset_password_state.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/password_textfield.dart';
import 'package:beatask_flutter/features/widgets/snack_bar_helper.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ResetPasswordScreen extends StatelessWidget {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmedPasswordController =
      TextEditingController();
  ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return
        // Scaffold(
        //   resizeToAvoidBottomInset: false,
        //   backgroundColor: Colors.white,
        //   body: SafeArea(
        //     child: Column(
        //       children: [
        //         Expanded(
        //           child: SingleChildScrollView(
        //             child: Column(
        //               crossAxisAlignment: CrossAxisAlignment.start,
        //               children: [
        //                 const Gap(20),
        //                 _header(context),
        //                 const Gap(180),
        //                 _body(context),
        //               ],
        //             ),
        //           ),
        //         ),
        //         ButtonWidget(
        //           label: "Next",
        //           color: Color(0xff12CCB7),
        //           style: Theme.of(context).textTheme.titleSmall?.copyWith(
        //                 fontSize: 15,
        //               ),
        //           onTap: () {
        //             final password = passwordController.text.trim();
        //             final confirmedPassword =
        //                 confirmedPasswordController.text.trim();
        //             context.read<ResetPasswordCubit>().resetYourPassword(
        //                 password: password, confirmPassword: confirmedPassword);
        //           },
        //           borderRadius: 31,
        //         ).padding(
        //           EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        //         ),
        //       ],
        //     ),
        //   ),
        // );
        Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
          listener: (context, state) {
            if (state is ResetPasswordFailure) {
              SnackBarHelper.show(context, state.error,
                  backgroundColor: PrimaryColors.whiteColor);
            } else if (state is ResetPasswordSuccess) {
              SnackBarHelper.show(
                  context, "Your password has been updated successfully",
                  backgroundColor: PrimaryColors.whiteColor);
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Gap(20),
                        _header(context),
                        const Gap(180),
                        _body(context),
                      ],
                    ),
                  ),
                ),
                ButtonWidget(
                  label: "Next",
                  color: const Color(0xff12CCB7),
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 15,
                      ),
                  isLoading: state is ResetPasswordLoading,
                  onTap: () {
                    final password = passwordController.text.trim();
                    final confirmedPassword =
                        confirmedPasswordController.text.trim();
                    context.read<ResetPasswordCubit>().resetYourPassword(
                          password: password,
                          confirmPassword: confirmedPassword,
                        );
                  },
                  borderRadius: 31,
                ).padding(
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return SizedBox(
      height: context.height * 0.06,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ImageView(
            Assets.images.main.beatHeader.path,
            height: context.height * 0.06,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.chevron_left,
                  size: 30,
                  color: PrimaryColors.lightBlack,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Reset Password",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Color(0xff181818),
                fontSize: 30,
              ),
        ),
        const Gap(10),
        Text(
          "Don’t worry it happens. Please enter the address associated with your account.",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 15,
                color: PrimaryColors.dimGrey,
              ),
        ),
        const Gap(10),
        Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.lock_open,
                  size: 20,
                  color: Color(0xff2A2A2A),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: PasswordTextField(
                    controller: passwordController,
                    hint: "Password",
                  ),
                ),
              ],
            ),
            const Gap(10),
            Row(
              children: [
                Icon(
                  Icons.lock_open,
                  size: 20,
                  color: Color(0xff2A2A2A),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: PasswordTextField(
                    controller: confirmedPasswordController,
                    hint: "Confirm Password",
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 20, vertical: 0),
    );
  }
}
