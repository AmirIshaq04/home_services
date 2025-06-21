import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/deactivate_account/deactivate_account_state.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/delete_account/delete_account_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/delete_account/delete_account_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:gap/gap.dart';

class DeleteAccountProfessioanl extends StatelessWidget {
  DeleteAccountProfessioanl({super.key});
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      appBar: CustomAppBar(
        showUnderline: true,
        leadingIcon: Icons.chevron_left,
        onTap: () {
          Navigator.pop(context);
        },
        leadingIconColor: Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: Color(0xffB8B8B8),
            ),
        text: "Delete Account",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: BlocConsumer<DeleteAccountCubit, DeleteAccountState>(
            listener: (context, state) {
          final progress = ProgressHUD.of(context);
          if (state is DeleteAccountLoading) {
            progress?.show();
          } else {
            progress?.dismiss();
          }
          if (state is DeleteAccountSuccess) {
            toast(state.message);
            navigationService.replace(name: Routes.ONBOARDING);
          } else if (state is DeleteAccountFailure) {
            toast(state.error);
          }
        }, builder: (context, state) {
          return Column(
            children: [
              const Gap(20),
              ImageView(
                Assets.images.userProfile.askingQuestion.path,
                height: context.height * 0.3,
              ).center(),
              const Gap(30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "By deleting your account:",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 20,
                          color: PrimaryColors.deactivateAccountColor,
                        ),
                  ),
                  const Gap(15),
                  Text(
                    "You will no longer be able to login to your account. Your account will be deactivated.",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 13,
                          height: 1.5,
                          color: PrimaryColors.deactivateAccountColor,
                        ),
                  ),
                  const Gap(50),
                  Text(
                    "Enter Password to Deactivate",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 18,
                          color: PrimaryColors.deactivateAccountColor,
                        ),
                  ),
                  const Gap(15),
                  ProfileSetupTextfield(
                    controller: controller,
                    suffixIcon: Icon(
                      Icons.visibility,
                      color: PrimaryColors.lightGray,
                    ),
                  ),
                  const Gap(30),
                  ButtonWidget(
                      height: context.height * 0.068,
                      color: PrimaryColors.darkGreenColor,
                      borderRadius: 31,
                      label: "Delete",
                      onTap: () {
                        final password = controller.text.trim();
                        final email = "stripetestp@yopmail.com";
                        final String token =
                            "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4NGRjYzI4YjUwOTc2MjEzNDQ3ZTQxMiIsImVtYWlsIjoic3RyaXBldGVzdHBAeW9wbWFpbC5jb20iLCJpYXQiOjE3NTA1MDgzOTksImV4cCI6MTc1MTExMzE5OX0.FHTfD-Pf0YbIzHzxm6oK9ynAlM8Ty1HOf5Px-i8GOio";
                        context.read<DeleteAccountCubit>().deleteYourAccount(
                            token: token, email: email, password: password);
                      })
                ],
              )
            ],
          ).padding(
            EdgeInsets.symmetric(horizontal: 21, vertical: 0),
          );
        }),
      ),
    );
  }
}
