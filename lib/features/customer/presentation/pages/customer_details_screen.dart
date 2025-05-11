import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit_state.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/profile_details_widget.dart';
import 'package:beatask_flutter/features/widgets/profile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class CustomerDetailsScreen extends StatelessWidget {
  CustomerDetailsScreen({super.key});
  final TextEditingController firsNameController = TextEditingController();
  final TextEditingController secondNameController = TextEditingController();
  final TextEditingController emailAddressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController homeAddressController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        leadingIcon: Icons.chevron_left,
        onTap: () {
          navigationService.to(name: Routes.ONBOARDING);
        },
        leadingIconColor: Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: Color(0xffB8B8B8),
            ),
        text: "Create Account",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _profileHeader(context),
            const Gap(60),
            BlocBuilder<AuthCubit, AuthCubitState>(builder: (context, state) {
              return ProfileDetailsWidget(
                firstNameController: firsNameController,
                secondNameController: secondNameController,
                emailController: emailAddressController,
                phoneController: phoneController,
                passwordController: passwordController,
                addressController: homeAddressController,
                descriptionController: descriptionController,
                descriptionText: "Home Address",
                twoFactorvalue: state.twoFactorAuth,
                twoFactorOnChanged: (value) {
                  context.read<AuthCubit>().onTwoFactorAuth(value ?? false);
                },
                termsvalue: state.agreedToTerms,
                termsOnChanged: (value) {
                  context.read<AuthCubit>().onAgreedToTerms(value ?? false);
                },
                onTap: () {
                  final accountType =
                      context.read<AccountTypeCubit>().state.selected;
                 // final accountType = "customer";

                  final email = emailAddressController.text.trim();
                  final firstName = firsNameController.text.trim();
                  final secondName = secondNameController.text.trim();
                  final phone = phoneController.text.trim();
                  final password = passwordController.text.trim();
                  final homeAddress = homeAddressController.text.trim();
                  final description = descriptionController.text.trim();
                  final profileImage = state.profilePicture;
                  context.read<AuthCubit>().register(
                      email: email,
                      password: password,
                      firstName: firstName,
                      lastName: secondName,
                      phone: phone,
                      description: description,
                      profileImage: profileImage,
                      accountType: accountType,
                      homeAddress: homeAddress);
                },
              );
            })
          ],
        ).padding(
          EdgeInsets.symmetric(horizontal: 17, vertical: 0),
        ),
      ),
    );
  }

  Widget _profileHeader(BuildContext context) {
    return Column(
      children: [
        const Gap(15),
        BlocBuilder<AuthCubit, AuthCubitState>(builder: (context, state) {
          return GestureDetector(
              onTap: () {
                context.read<AuthCubit>().pickProfile();
              },
              child: ProfileWidget().center());
        }),
        const Gap(
          10,
        ),
        Text(
          "Add a profile picture",
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontSize: 18, color: Color(0xff2A2A2A)),
        ),
      ],
    );
  }
}
