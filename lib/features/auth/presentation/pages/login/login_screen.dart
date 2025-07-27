import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/login/login_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/login/login_cubit_state.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/snack_bar_helper.dart';
import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  @override
  void initState() {
    super.initState();
    _loadRememberedCredentials();
  }

  final TextEditingController passwordController = TextEditingController();
  void _loadRememberedCredentials() async {
    final remember = StorageService.hasData(StorageKeys.rememberMe);
    if (remember) {
      final savedEmail =
          await StorageService.getValue(StorageKeys.rememberedEmail);
      final savedPassword =
          await StorageService.getValue(StorageKeys.rememberedPassword);
      debugPrint("Loaded email: $savedEmail");
      debugPrint("Loaded password: $savedPassword");
      emailController.text = savedEmail ?? '';
      passwordController.text = savedPassword ?? '';

      final cubit = context.read<LoginCubit>();
      cubit.onEmailChanged(savedEmail ?? '');
      cubit.onPasswordChanged(savedPassword ?? '');
      cubit.onRemberMe(true);
    }
  }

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
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginStateFailure) {
          SnackBarHelper.show(context, state.error,
              backgroundColor: PrimaryColors.whiteColor);
        }
      },
      builder: (context, state) {
        final isLoading = state is LoginStateLoading;
        final isFormValid = emailController.text.contains("@") &&
            passwordController.text.isNotEmpty;
        final rememberMe = state is LoginStateSuccess && state.rememberMe;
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
                Icon(Icons.email_outlined, size: 20, color: Color(0xff2A2A2A)),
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
                Icon(Icons.lock_outline_rounded,
                    size: 20, color: Color(0xff2A2A2A)),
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
            const Gap(5),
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
                        value: rememberMe,
                        onChanged: (value) {
                          context.read<LoginCubit>().onRemberMe(value ?? false);
                        },
                        activeColor: PrimaryColors.darkGreenColor,
                        side: BorderSide(
                          color: rememberMe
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
            const Gap(100),
            ButtonWidget(
              label: "Next",
              color: isFormValid
                  ? PrimaryColors.darkGreenColor
                  : PrimaryColors.disableButtonColor,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontSize: 15,
                  ),
              onTap: isFormValid && !isLoading
                  ? () {
                      final email = emailController.text.trim();
                      final password = passwordController.text.trim();
                      context.read<LoginCubit>().login(email, password);
                    }
                  : null,
              borderRadius: 31,
              isLoading: isLoading,
            ),
          ],
        ).padding(EdgeInsets.symmetric(horizontal: 20));
      },
    );
  }
}
