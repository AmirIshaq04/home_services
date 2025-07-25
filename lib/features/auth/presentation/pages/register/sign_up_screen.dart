import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/google_login/google_login_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/sign_up/sign_up_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/sign_up/sign_up_state.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/widgets/social_signin_widget.dart';
import 'package:beatask_flutter/features/widgets/password_textfield.dart';
import 'package:flutter/material.dart';

import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:gap/gap.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmedPasswordController =
      TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(20),
              _header(context),
              const Gap(100),
              _body(context),
              const Gap(10),
              //  _footer(context),
            ],
          ),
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
    final accountType = context.read<AccountTypeCubit>().state.selected;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Signup",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Color(0xff181818),
                fontSize: 30,
              ),
        ),
        const Gap(10),
        Row(
          children: [
            Icon(
              Icons.email_outlined,
              size: 20,
              color: Color(0xff2A2A2A),
            ),
            SizedBox(width: 8),
            Expanded(
              child: TextFieldWidget(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || !value.contains("@")) {
                    return "Please Enter valid email address";
                  }
                  return null;
                },
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                hint: "Email ID",
                onChanged: (value) {},
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Icon(
              Icons.lock_outline_rounded,
              size: 20,
              color: Color(0xff2A2A2A),
            ),
            SizedBox(width: 8),
            Expanded(
              child: PasswordTextField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter password";
                  }
                  if (value.length < 8) {
                    return "Password must be at least 8 characters";
                  }
                  if (!RegExp(
                          r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~%^(),.?":{}|<>]).{8,}$')
                      .hasMatch(value)) {
                    return "Password must contain a special character";
                  }
                  return null;
                },
                controller: passwordController,
                hint: "Password",
              ),
            ),
          ],
        ),
        const Gap(10),
        Text(
          "Atleast 8 Characters with combination Special Characters.",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Color(0xffB8B8B8),
                fontSize: 10,
              ),
        ).padding(
          EdgeInsets.only(left: 25),
        ),
        const Gap(20),
        Row(
          children: [
            Icon(
              Icons.lock_outline_rounded,
              size: 20,
              color: Color(0xff2A2A2A),
            ),
            SizedBox(width: 8),
            Expanded(
              child: PasswordTextField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter confirm password";
                  }
                  if (value != passwordController.text) {
                    return "Passwords do not match";
                  }
                  return null;
                },
                controller: confirmedPasswordController,
                hint: "Confirm Password",
              ),
            ),
          ],
        ),
        const Gap(30),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text:
                    "By continuing to use Beatask, you agree with the Beatask's ",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      color: Color(0xff5A5A5A),
                    ),
              ),
              TextSpan(
                text: "Terms ",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      color: PrimaryColors.darkPurple,
                      decoration: TextDecoration.underline,
                      decorationThickness: 1,
                      decorationColor: PrimaryColors.darkPurple,
                      decorationStyle: TextDecorationStyle.solid,
                    ),
              ),
              TextSpan(
                text: "and ",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      color: Color(0xff5A5A5A),
                    ),
              ),
              TextSpan(
                text: "Privacy Notice.",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      color: PrimaryColors.darkPurple,
                      decoration: TextDecoration.underline,
                      decorationThickness: 1,
                      decorationColor: PrimaryColors.darkPurple,
                      decorationStyle: TextDecorationStyle.solid,
                    ),
              ),
            ],
          ),
        ),
        const Gap(35),
        Column(
          children: [
            BlocConsumer<SignUpCubit, SignUpState>(
              listener: (context, state) {
                if (state is SignUpStateFailure) {
                  toast(state.error);
                }
                if (state is SignUpStateSuccess) {
                  toast("Verification code has been sent to your email");
                }
              },
              builder: (context, state) {
                final bool isLoading = state is SignUpStateLoading;
                return ButtonWidget(
                  height: 50,
                  label: "Next",
                  isLoading: isLoading,
                  color: const Color(0xff12CCB7),
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 15,
                      ),
                  onTap: () {
                    final email = emailController.text.trim();
                    final password = passwordController.text.trim();
                    final confirmPassword =
                        confirmedPasswordController.text.trim();
                    final passwordRegex = RegExp(
                        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~%^(),.?":{}|<>]).{8,}$');

                    final accountType =
                        context.read<AccountTypeCubit>().state.selected;

                    if (email.isEmpty ||
                        password.isEmpty ||
                        confirmPassword.isEmpty) {
                      toast("Please fill all fields");
                      return;
                    }

                    if (!email.contains("@")) {
                      toast("Please enter a valid email address");
                      return;
                    }

                    if (password.length < 8) {
                      toast("Password must be at least 8 characters long");
                      return;
                    }

                    if (!passwordRegex.hasMatch(password)) {
                      toast(
                          "Password must be 8+ chars, with upper, lower, digit & special char");
                      return;
                    }

                    if (password != confirmPassword) {
                      toast("Passwords do not match");
                      return;
                    }

                    context.read<SignUpCubit>().signUp(
                          accountType: accountType,
                          email: email,
                          password: password,
                        );
                  },
                  borderRadius: 31,
                );
              },
            ),
            const Gap(15),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: Color(0xffB8B8B8),
                    thickness: 1,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text("Or",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14,
                            color: Color(0xffB8B8B8),
                          )),
                ),
                Expanded(
                  child: Divider(
                    color: Color(0xffB8B8B8),
                    thickness: 1,
                  ),
                ),
              ],
            ),
            const Gap(20),
            if (accountType == SelectedAccountType.customer)
              ButtonWidget(
                height: 50,
                label: "Continue as a Guest",
                color: Color(0xff053138),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 15,
                    ),
                borderRadius: 31,
                onTap: () {},
              ),
            const Gap(20),
            if (accountType == SelectedAccountType.customer)
              SocialSigninWidget(
                  onTap: () {
                    context.read<GoogleLoginCubit>().googleSignIn();
                  },
                  text: "Google",
                  image: Assets.images.main.google),
          ],
        ),
        const Gap(10),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 20, vertical: 0),
    );
  }
}
