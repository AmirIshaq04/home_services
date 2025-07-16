import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/google_login/google_login_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/login/login_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/login/login_cubit_state.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/widgets/social_signin_widget.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(50),
            _header(context),
            const Gap(150),
            _body(context),
          ],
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
    return BlocBuilder<LoginCubit, LoginCubitState>(builder: (context, state) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Login",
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
                  onChanged: (value) {
                    context.read<LoginCubit>().onEmailChanged(value);
                  },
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
                child: TextFieldWidget(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter password";
                    }
                    return null;
                  },
                  controller: passwordController,
                  keyboardType: TextInputType.text,
                  postfixIcon: Icon(
                    Icons.visibility,
                    color: Color(0xffB8B8B8),
                  ),
                  hint: "Password",
                  onChanged: (value) {
                    context.read<LoginCubit>().onPasswordChanged(value);
                  },
                ),
              ),
            ],
          ),
          Gap(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Transform.scale(
                    alignment: Alignment.centerLeft,
                    scale: 0.8,
                    child: Checkbox(
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity:
                          VisualDensity(horizontal: -4, vertical: -4),
                      value: state.rememberMe,
                      onChanged: (value) {
                        context.read<LoginCubit>().onRemberMe(value ?? false);
                      },
                      activeColor: PrimaryColors.darkGreenColor,
                      side: BorderSide(
                        color: state.rememberMe
                            ? Colors.transparent
                            : PrimaryColors.lightGray,
                        width: 1.5,
                      ),
                    ),
                  ),
                  const Gap(5),
                  Text(
                    "Remember Me",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Color(0xff2A2A2A),
                          fontSize: 14,
                        ),
                  ),
                ],
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      navigationService.to(name: Routes.FORGOTPASSWORD);
                    },
                    child: Text(
                      "Forgot Password",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Color(0xff12CCB7),
                            fontSize: 14,
                          ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Gap(100),
          ButtonWidget(
            label: "Next",
            color: state.isFormValid
                ? PrimaryColors.darkGreenColor
                : PrimaryColors.disableButtonColor,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontSize: 15,
                ),
            onTap: state.isFormValid
                ? () {
                    final email = emailController.text.trim();
                    final password = passwordController.text.trim();
                    context.read<LoginCubit>().login(email, password);
                  }
                : null,
            borderRadius: 31,
          ),
        ],
      ).padding(
        EdgeInsets.symmetric(horizontal: 20, vertical: 0),
      );
    });
  }

  // Widget _footer(BuildContext context) {
  //   return Column(
  //     children: [
  //       Row(
  //         children: [
  //           Expanded(
  //             child: Divider(
  //               color: Color(0xffB8B8B8),
  //               thickness: 1,
  //             ),
  //           ),
  //           Padding(
  //             padding: const EdgeInsets.symmetric(horizontal: 8),
  //             child: Text("Or",
  //                 style: Theme.of(context).textTheme.bodySmall?.copyWith(
  //                       fontSize: 14,
  //                       color: Color(0xffB8B8B8),
  //                     )),
  //           ),
  //           Expanded(
  //             child: Divider(
  //               color: Color(0xffB8B8B8),
  //               thickness: 1,
  //             ),
  //           ),
  //         ],
  //       ),
  //       const Gap(15),
  //       ButtonWidget(
  //         label: "Continue as a Guest",
  //         color: Color(0xff053138),
  //         style: Theme.of(context).textTheme.titleMedium?.copyWith(
  //               fontSize: 15,
  //             ),
  //         borderRadius: 31,
  //         onTap: () {},
  //       ),
  //       const Gap(20),
  //       Row(
  //         children: [
  //           Expanded(
  //             child: SocialSigninWidget(
  //               onTap: () {
  //                 context.read<GoogleLoginCubit>().googleSignIn();
  //               },
  //               text: "Google",
  //               image: Assets.images.main.google,
  //             ),
  //           ),
  //           const Gap(10),
  //           Expanded(
  //             child: SocialSigninWidget(
  //               onTap: () {

  //               },
  //               text: "Apple",
  //               image: Assets.images.main.apple,
  //             ),
  //           ),
  //         ],
  //       ),
  //       const Gap(30),
  //       RichText(
  //         text: TextSpan(
  //           children: [
  //             TextSpan(
  //               text: "Don’t have an account? ",
  //               style: Theme.of(context).textTheme.bodySmall?.copyWith(
  //                     fontSize: 14,
  //                     color: Color(0xff1E1E1E),
  //                   ),
  //             ),
  //             TextSpan(
  //               text: "Sign Up",
  //               style: Theme.of(context).textTheme.bodySmall?.copyWith(
  //                     fontSize: 14,
  //                     color: Color(0xff12CCB7),
  //                   ),
  //               recognizer: TapGestureRecognizer()
  //                 ..onTap = () {
  //                   navigationService.to(name: Routes.ONBOARDING);
  //                 },
  //             ),
  //           ],
  //         ),
  //       ),
  //       const Gap(10),
  //     ],
  //   ).padding(
  //     EdgeInsets.symmetric(horizontal: 20, vertical: 0),
  //   );
  // }
}
