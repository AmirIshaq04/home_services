import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class ProfileSetupTextfield extends StatelessWidget {
  final Widget? suffixIcon;
  final String? errorText;
  final Color? backgroundColor;
  final String? hintText;
  final int? maxLines;
  final int? minLines;
  final double? height;
  final TextEditingController controller;
  final bool? readOnly;
  final Function()? onTap;
  final TextStyle? hintStyle;
  final TextInputType? textInputType;
  final Function(String)? onChanged;
  const ProfileSetupTextfield(
      {super.key,
      this.errorText,
      this.readOnly = false,
      this.suffixIcon,
      this.maxLines,
      this.minLines,
      this.onChanged,
      this.textInputType,
      this.height,
      this.onTap,
      required this.controller,
      this.hintText,
      this.hintStyle,
      this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? Colors.transparent,
      height: height ?? context.height * 0.065,
      child: TextField(
        keyboardType: textInputType,
        onChanged: onChanged,
        controller: controller,
        onTap: onTap,
        maxLines: maxLines ?? 1,
        minLines: minLines,
        readOnly: readOnly ?? false,
        style: TextStyle(color: PrimaryColors.darkBlack),
        cursorHeight: 18,
        cursorColor: PrimaryColors.lightGray,
        decoration: InputDecoration(
          errorText: errorText,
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
