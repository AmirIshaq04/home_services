import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:flutter/material.dart';

class SearchWidget extends StatelessWidget {
  final String hintText;
  final Function()? onTap;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final bool readOnly;
  final IconData? icon;
  final IconData? postfixIcon;
  final Function()? postfixOnTap;

  const SearchWidget({
    super.key,
    required this.hintText,
    this.onChanged,
    this.postfixIcon,
    this.postfixOnTap,
    this.onTap,
    this.icon,
    this.readOnly = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: PrimaryColors.whiteColor,
      child: TextField(
        readOnly: readOnly,
        onTap: onTap,
        style: TextStyle(color: PrimaryColors.darkBlack),
        cursorHeight: 18,
        cursorColor: PrimaryColors.lightBlack,
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
            hintText: hintText,
            hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: PrimaryColors.lightBlack,
                  fontSize: 15,
                ),
            suffixIcon: InkWell(
              onTap: postfixOnTap,
              child: Icon(
                postfixIcon,
                color: PrimaryColors.darkBlack,
                size: 18,
              ),
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(
                top: 5.0,
              ),
              child: Icon(
                icon,
                color: PrimaryColors.lightGray,
              ),
            ),
            border: OutlineInputBorder(
                borderRadius: AppBorderRadius.BORDER_RADIUS_26,
                borderSide: BorderSide(
                  color: PrimaryColors.lightGray,
                )),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppBorderRadius.BORDER_RADIUS_26,
              borderSide: BorderSide(
                color: PrimaryColors.lightGray,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppBorderRadius.BORDER_RADIUS_26,
              borderSide: BorderSide(
                color: PrimaryColors.lightGray,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 10)),
      ),
    );
  }
}
