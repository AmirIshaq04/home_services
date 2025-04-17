import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class ProfileSetupTextfield extends StatelessWidget {
  final Widget? suffixIcon;
  const ProfileSetupTextfield({super.key, this.suffixIcon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.height * 0.065,
      child: TextField(
        cursorHeight: 18,
        cursorColor: PrimaryColors.lightGray,
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          enabledBorder: OutlineInputBorder(
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
            borderSide: BorderSide(color: PrimaryColors.lightGray),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
            borderSide: BorderSide(color: PrimaryColors.lightGray),
          ),
        ),
      ),
    );
  }
}
