import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfileDetailsWidget extends StatelessWidget {
  final Function() onTap;
  final TextEditingController firstNameController;
  final TextEditingController secondNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController phoneController;
  final TextEditingController addressController;
  final TextEditingController descriptionController;
  final String descriptionText;
  final bool termsvalue;
  final bool twoFactorvalue;
  final ValueChanged<bool?> termsOnChanged;
  final ValueChanged<bool?> twoFactorOnChanged;
  const ProfileDetailsWidget(
      {super.key,
      required this.onTap,
      required this.termsOnChanged,
      required this.termsvalue,
      required this.twoFactorOnChanged,
      required this.twoFactorvalue,
      required this.descriptionText,
      required this.firstNameController,
      required this.secondNameController,
      required this.emailController,
      required this.passwordController,
      required this.phoneController,
      required this.addressController,
      required this.descriptionController});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(Icons.person_outline,
                size: 20, color: PrimaryColors.greyBlackColor),
            SizedBox(width: 8),
            Expanded(
              child: TextFieldWidget(
                controller: firstNameController,
                keyboardType: TextInputType.text,
                hint: "First Legal Name",
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Icon(Icons.person_outline,
                size: 20, color: PrimaryColors.greyBlackColor),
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
            Icon(Icons.email_outlined,
                size: 20, color: PrimaryColors.greyBlackColor),
            SizedBox(width: 8),
            Expanded(
              child: TextFieldWidget(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                hint: "Email Address",
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Icon(Icons.phone_outlined,
                size: 20, color: PrimaryColors.greyBlackColor),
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
            Icon(Icons.lock_open_outlined,
                size: 20, color: PrimaryColors.greyBlackColor),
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
                controller: addressController,
                keyboardType: TextInputType.text,
                hint: descriptionText,
              ),
            ),
          ],
        ),
        const Gap(20),
        Row(
          children: [
            Icon(Icons.notes_outlined,
                size: 20, color: PrimaryColors.greyBlackColor),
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
                  activeColor: PrimaryColors.darkGreenColor,
                  value: termsvalue,
                  onChanged: termsOnChanged),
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
                            color: PrimaryColors.darkGreenColor,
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
                  activeColor: PrimaryColors.darkGreenColor,
                  value: twoFactorvalue,
                  onChanged: twoFactorOnChanged),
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
          color: PrimaryColors.darkGreenColor,
          label: "Next",
          onTap: onTap,
        ),
      ],
    ).padding(
      EdgeInsets.only(bottom: 20),
    );
  }
}
