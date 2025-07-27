import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/forgot_password/forgot_password_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/forgot_password/forgot_password_cubit_state.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/snack_bar_helper.dart';
import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ForgotPassword extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocConsumer<ForgotPasswordCubit, ForgotPasswordCubitState>(
          listener: (context, state) {
            if (state is ForgotPasswordFailure) {
              SnackBarHelper.show(context, state.error,
                  backgroundColor: PrimaryColors.whiteColor);
            } else if (state is ForgotPasswordSuccess) {
              SnackBarHelper.show(
                  context, "Reset Link has been sent to your email",
                  backgroundColor: PrimaryColors.whiteColor);
            }
          },
          builder: (context, state) {
            final isFormValid = emailController.text.contains("@");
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
                  color: isFormValid
                      ? PrimaryColors.darkGreenColor
                      : PrimaryColors.disableButtonColor,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 15,
                      ),
                  isLoading: state is ForgotPasswordLoading,
                  onTap: isFormValid
                      ? () {
                          final email = emailController.text.trim();
                          context
                              .read<ForgotPasswordCubit>()
                              .sendPasswordLink(email: email);
                        }
                      : null,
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
          "Forgot Password?",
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
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                hint: "Email ID",
              ),
            ),
          ],
        ),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 20, vertical: 0),
    );
  }
}
