import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/profile_details_widget.dart';
import 'package:beatask_flutter/features/widgets/profile_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfessionalDetailsScreen extends StatelessWidget {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  ProfessionalDetailsScreen({super.key});
  final TextEditingController firsNameController = TextEditingController();
  final TextEditingController secondNameController = TextEditingController();
  final TextEditingController emailAddressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController businessAddressController =
      TextEditingController();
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
            ProfileDetailsWidget(
              buttonColor: Colors.green,
              formKey: _formKey,
              termsOnChanged: (value) {},
              termsvalue: false,
              twoFactorOnChanged: (value) {},
              twoFactorvalue: false,
              firstNameController: firsNameController,
              secondNameController: secondNameController,
              emailController: emailAddressController,
              phoneController: phoneController,
              passwordController: passwordController,
              addressController: businessAddressController,
              descriptionController: descriptionController,
              descriptionText: "Business Address",
              onTap: () {
                navigationService.to(name: Routes.UPLOADDOCUMENTS);
              },
            )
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
        ProfileWidget().center(),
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
