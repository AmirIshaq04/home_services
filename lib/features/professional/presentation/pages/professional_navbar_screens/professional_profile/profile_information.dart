import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_state.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ProfileInformation extends StatelessWidget {
  const ProfileInformation({super.key});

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
        text: "Profile Setup",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _body(context),
          ],
        ),
      ),
      bottomNavigationBar: BlocBuilder<ProfessionalProfileEditCubit,
          ProfessionalProfileEditState>(builder: (context, state) {
        return BottomAppBar(
          color: PrimaryColors.whiteColor,
          child: Row(
            children: [
              Expanded(
                child: OrderStatusButton(
                  onTap: () {
                    context
                        .read<ProfessionalProfileEditCubit>()
                        .profileSetupOption(ProfileInformationEdit.cancel);
                  },
                  borderColor: PrimaryColors.lightGray,
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 16,
                        color: state.profileSetupOptions ==
                                ProfileInformationEdit.cancel
                            ? PrimaryColors.whiteColor
                            : PrimaryColors.darkPurple,
                      ),
                  height: context.height * 0.06,
                  buttonColor:
                      state.profileSetupOptions == ProfileInformationEdit.cancel
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.whiteColor,
                  text: "Cancel",
                ),
              ),
              Gap(10),
              Expanded(
                child: OrderStatusButton(
                  onTap: () {
                    context
                        .read<ProfessionalProfileEditCubit>()
                        .profileSetupOption(ProfileInformationEdit.edit);
                  },
                  borderColor: PrimaryColors.lightGray,
                  height: context.height * 0.06,
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 16,
                        color: state.profileSetupOptions ==
                                ProfileInformationEdit.edit
                            ? PrimaryColors.whiteColor
                            : PrimaryColors.darkPurple,
                      ),
                  buttonColor:
                      state.profileSetupOptions == ProfileInformationEdit.edit
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.whiteColor,
                  text: "Edit",
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 55,
              child: ImageView(Assets.images.userProfile.customerProfile.path)
                  .center(),
            ),
            Positioned(
              bottom: 4,
              right: 7,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: PrimaryColors.darkGreenColor,
                child: ImageView(
                  Assets.images.userProfile.pencil.path,
                  height: context.height * 0.012,
                ),
              ),
            )
          ],
        ),
        const Gap(30),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Profile Information",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 19,
                  ),
            ),
            const Gap(30),
            Text(
              "Legal First Name",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(),
            const Gap(15),
            Text(
              "Legal Last Name",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(),
            const Gap(15),
            Text(
              "Email",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(),
            const Gap(15),
            Text(
              "Phone Number",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(),
            const Gap(15),
            Text(
              "Business Address",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: PrimaryColors.selectPaymentTextColor,
                    fontSize: 15,
                  ),
            ),
            const Gap(10),
            ProfileSetupTextfield(),
          ],
        ),
        Gap(10),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
    );
  }
}
