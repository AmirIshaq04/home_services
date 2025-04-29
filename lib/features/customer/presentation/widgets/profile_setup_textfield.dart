import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class ProfileSetupTextfield extends StatelessWidget {
  final Widget? suffixIcon;
  final Color? backgroundColor;
  final String? hintText;
  bool? readOnly;
  final Function()? onTap;
  final TextStyle? hintStyle;
  ProfileSetupTextfield(
      {super.key,
      this.readOnly = false,
      this.suffixIcon,
      this.onTap,
      this.hintText,
      this.hintStyle,
      this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? Colors.transparent,
      height: context.height * 0.065,
      child: TextField(
        onTap: onTap,
        readOnly: readOnly ?? false,
        style: TextStyle(color: PrimaryColors.darkBlack),
        cursorHeight: 18,
        cursorColor: PrimaryColors.lightGray,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.only(bottom: 10.0, left: 10.0),
          hintText: hintText,
          hintStyle: hintStyle,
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
