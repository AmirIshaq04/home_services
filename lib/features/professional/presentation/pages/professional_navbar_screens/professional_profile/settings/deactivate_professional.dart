import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/deactivate_account/deactivate_account_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/deactivate_account/deactivate_account_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:gap/gap.dart';

class DeactivateProfessional extends StatelessWidget {
  DeactivateProfessional({super.key});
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
        text: "Deactivate Account",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: BlocConsumer<DeactivateAccountCubit, DeactivateAccountState>(
            listener: (context, state) {
          final progress = ProgressHUD.of(context);
          if (state is DeactivateAccountLoading) {
            progress?.show();
          } else {
            progress?.dismiss();
          }
          if (state is DeactivateAccountSuccess) {
            toast(state.message);
            navigationService.replace(name: Routes.ONBOARDING);
          } else if (state is DeactivateAccountFailure) {
            toast(state.error);
          }
        }, builder: (context, state) {
          return Column(
            children: [
              const Gap(20),
              Center(
                child: ImageView(
                  Assets.images.userProfile.askingQuestion.path,
                  height: context.height * 0.3,
                ),
              ),
              const Gap(30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "By deactivating your account:",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 20,
                          color: PrimaryColors.deactivateAccountColor,
                        ),
                  ),
                  const Gap(15),
                  Text(
                    "You may come back in the 15 days and enjoy our services, in case you change mind.",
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
                      label: "Deactivate",
                      onTap: () {
                        final password = controller.text.trim();
                        final email = "stripep@yopmail.com";
                        final String token =
                            "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4NGRjYzI4YjUwOTc2MjEzNDQ3ZTQxMiIsImVtYWlsIjoic3RyaXBldGVzdHBAeW9wbWFpbC5jb20iLCJpYXQiOjE3NTA0NDM5NjEsImV4cCI6MTc1MTA0ODc2MX0.U5XfyiM6cIMoZBH-FDLV6be7HOBtgGoWazpG2aWVHes";
                        context
                            .read<DeactivateAccountCubit>()
                            .deactivateYourAccount(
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
