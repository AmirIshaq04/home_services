import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:flutter/material.dart';

class SearchWidget extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  const SearchWidget({
    super.key,
    required this.hintText,
    this.onChanged,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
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
          prefixIcon: Padding(
            padding: const EdgeInsets.only(
              top: 5.0,
            ),
            child: Icon(
              Icons.search,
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
    );
  }
}
