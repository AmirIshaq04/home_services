import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/reset_password/reset_password_cubit.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/password_textfield.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:easy_localization/easy_localization.dart';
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
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header(context),
                    const Gap(30),
                    _body(context),
                  ],
                ),
              ),
            ),
            ButtonWidget(
              label: "Next",
              color: Color(0xff12CCB7),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontSize: 15,
                  ),
              onTap: () {
                final password = passwordController.text.trim();
                final confirmedPassword =
                    confirmedPasswordController.text.trim();
                context.read<ResetPasswordCubit>().resetYourPassword(
                    password: password, confirmPassword: confirmedPassword);
              },
              borderRadius: 31,
            ).padding(
              EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: context.height * 0.32,
      child: ImageView(
        Assets.images.main.forgotPasswordHeader.path,
        fit: BoxFit.cover,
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
