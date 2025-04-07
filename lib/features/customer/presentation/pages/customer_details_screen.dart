import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/profile_widget.dart';
import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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
          navigationService.to(name: Routes.ACCOUNTTYPE);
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
            _form(context),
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

  Widget _form(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(
              Icons.person_outline,
              size: 20,
              color: Color(0xff2A2A2A),
            ),
            SizedBox(width: 8),
            Expanded(
              child: TextFieldWidget(
                controller: firsNameController,
                keyboardType: TextInputType.text,
                hint: "First Legal Name",
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Icon(
              Icons.person_outline,
              size: 20,
              color: Color(0xff2A2A2A),
            ),
            SizedBox(width: 8),
            Expanded(
              child: TextFieldWidget(
                controller: secondNameController,
                keyboardType: TextInputType.text,
                hint: "Last Legal Name",
              ),
            ),
          ],
        ),
        const Gap(20),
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
                controller: emailAddressController,
                keyboardType: TextInputType.emailAddress,
                hint: "Email Address",
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Icon(
              Icons.phone_outlined,
              size: 20,
              color: Color(0xff2A2A2A),
            ),
            SizedBox(width: 8),
            Expanded(
              child: TextFieldWidget(
                controller: phoneController,
                keyboardType: TextInputType.number,
                hint: "Phone",
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Icon(
              Icons.lock_open_outlined,
              size: 20,
              color: Color(0xff2A2A2A),
            ),
            SizedBox(width: 8),
            Expanded(
              child: TextFieldWidget(
                controller: passwordController,
                postfixIcon: Icon(
                  Icons.visibility,
                  color: Color(0xffE8E8E8),
                ),
                keyboardType: TextInputType.text,
                hint: "Password",
              ),
            ),
          ],
        ),
        const Gap(10),
        Text(
          "Atleast 8 Characters with combination Special Characters.",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Color(0xffB8B8B8),
                fontSize: 10,
              ),
        ),
        const Gap(20),
        Row(
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 20,
              color: Color(0xff2A2A2A),
            ),
            SizedBox(width: 8),
            Expanded(
              child: TextFieldWidget(
                controller: homeAddressController,
                keyboardType: TextInputType.text,
                hint: "Home Address",
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Icon(
              Icons.notes_outlined,
              size: 20,
              color: Color(0xff2A2A2A),
            ),
            SizedBox(width: 8),
            Expanded(
              child: TextFieldWidget(
                controller: descriptionController,
                keyboardType: TextInputType.text,
                hint: "Description",
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Transform.scale(
              alignment: Alignment.centerLeft,
              scale: 0.8,
              child: Checkbox(
                activeColor: Color(0xff0ff12CCB7),
                value: true,
                onChanged: (value) {},
              ),
            ),
            Expanded(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "I agree to Beatask ",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14,
                            color: Color(0xff5A5A5A),
                          ),
                    ),
                    TextSpan(
                      text: "terms and conditions and privacy policy",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14,
                            color: Color(0xff12CCB7),
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Transform.scale(
              alignment: Alignment.centerLeft,
              scale: 0.8,
              child: Checkbox(
                activeColor: Color(0xff0ff12CCB7),
                value: true,
                onChanged: (value) {},
              ),
            ),
            Expanded(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Two-Factor Authentication",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14,
                            color: Color(0xff5A5A5A),
                          ),
                    ),
                    TextSpan(
                      text: "(2FA)",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 14,
                            color: Color(0xff12CCB7),
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const Gap(30),
        ButtonWidget(
          borderRadius: 31,
          color: Color(0xff12CCB7),
          label: "Next",
          onTap: () {},
        ),
      ],
    ).padding(
      EdgeInsets.only(bottom: 20),
    );
  }
}
