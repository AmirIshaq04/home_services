import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/features/widgets/password_textfield.dart';
import 'package:beatask_flutter/features/widgets/textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfileDetailsWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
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
  final Color buttonColor;
  final bool twoFactorvalue;
  final ValueChanged<bool?> termsOnChanged;
  final ValueChanged<bool?> twoFactorOnChanged;
  const ProfileDetailsWidget(
      {super.key,
      required this.onTap,
      required this.buttonColor,
      required this.formKey,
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
  // final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.person_outline,
                  size: 20, color: PrimaryColors.greyBlackColor),
              SizedBox(width: 12),
              Expanded(
                child: TextFieldWidget(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please Enter first name";
                    }
                    return null;
                  },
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
              SizedBox(width: 12),
              Expanded(
                child: TextFieldWidget(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please Enter first name";
                    }
                    return null;
                  },
                  controller: secondNameController,
                  keyboardType: TextInputType.text,
                  hint: "Last Legal Name",
                ),
              ),
            ],
          ),
          // const Gap(20),
          // Row(
          //   children: [
          //     Icon(Icons.email_outlined,
          //         size: 20, color: PrimaryColors.greyBlackColor),
          //     SizedBox(width: 12),
          //     Expanded(
          //       child: TextFieldWidget(
          //         autovalidateMode: AutovalidateMode.onUserInteraction,
          //         validator: (value) {
          //           if (value == null || !value.contains("@")) {
          //             return "Please Enter valid email address";
          //           }
          //           return null;
          //         },
          //         controller: emailController,
          //         keyboardType: TextInputType.emailAddress,
          //         hint: "Email Address",
          //       ),
          //     ),
          //   ],
          // ),
          const Gap(20),
          Row(
            children: [
              Icon(Icons.phone_outlined,
                  size: 20, color: PrimaryColors.greyBlackColor),
              SizedBox(width: 12),
              Expanded(
                child: TextFieldWidget(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please Enter a valid phone number";
                    }
                    if (value.length < 8 || value.length > 12) {
                      return "Phone number must be 8-12 digits";
                    }
                    return null;
                  },
                  controller: phoneController,
                  keyboardType: TextInputType.number,
                  hint: "Phone",
                ),
              ),
            ],
          ),
          // const Gap(20),
          // Row(
          //   children: [
          //     Icon(Icons.lock_open_outlined,
          //         size: 20, color: PrimaryColors.greyBlackColor),
          //     SizedBox(width: 12),
          //     Expanded(
          //         child: PasswordTextField(
          //       autovalidateMode: AutovalidateMode.onUserInteraction,
          //       validator: (value) {
          //         if (value == null || value.trim().isEmpty) {
          //           return "Password is required";
          //         }
          //         if (value.length < 8) {
          //           return "Password must be at least 8 characters";
          //         }
          //         if (!RegExp(r'^(?=.*?[!@#$%^&*(),.?":{}|<>])')
          //             .hasMatch(value)) {
          //           return "Password must contain at least one special character";
          //         }
          //         return null;
          //       },
          //       hint: 'Enter your password',
          //       controller: passwordController,
          //     )),
          //   ],
          // ),
          // const Gap(10),
          // Text(
          //   "Atleast 8 Characters with combination Special Characters.",
          //   style: Theme.of(context).textTheme.bodySmall?.copyWith(
          //         color: Color(0xffB8B8B8),
          //         fontSize: 10,
          //       ),
          // ),
          const Gap(20),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 20,
                color: Color(0xff2A2A2A),
              ),
              SizedBox(width: 12),
              Expanded(
                child: TextFieldWidget(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter the home address";
                    }
                    return null;
                  },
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
              SizedBox(width: 12),
              Expanded(
                child: TextFieldWidget(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter the description";
                    }
                    return null;
                  },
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
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                  value: termsvalue,
                  onChanged: termsOnChanged,
                  activeColor: PrimaryColors.darkGreenColor,
                  side: BorderSide(
                    color: termsvalue
                        ? Colors.transparent
                        : PrimaryColors.lightGray,
                    width: 1.5,
                  ),
                ),
              ),
              const SizedBox(width: 8),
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
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                  value: twoFactorvalue,
                  onChanged: twoFactorOnChanged,
                  activeColor: PrimaryColors.darkGreenColor,
                  side: BorderSide(
                    color: twoFactorvalue
                        ? Colors.transparent
                        : PrimaryColors.lightGray,
                    width: 1.5,
                  ),
                ),
              ),
              const SizedBox(width: 8),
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
            color: buttonColor,
            label: "Next",
            onTap: onTap,
          ),
        ],
      ).padding(
        EdgeInsets.only(bottom: 20),
      ),
    );
  }
}
