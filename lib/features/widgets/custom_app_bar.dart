import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? trailingIcon;
  final String? text;
  final Color? leadingIconColor;
  final IconData? leadingIcon;
  final TextStyle? style;
  final String? leadingText;
  final TextStyle? leadingTextStyle;
  final Function()? onTap;

  const CustomAppBar(
      {super.key,
      this.leadingIcon,
      this.text,
      this.leadingIconColor,
      this.leadingText,
      this.leadingTextStyle,
      this.trailingIcon,
      this.style,
      this.onTap});
  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 100,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      leading: Row(
        children: [
          InkWell(
            onTap: onTap,
            child: Icon(
              leadingIcon,
              size: 35,
              color: leadingIconColor,
            ),
          ),
          Text(
            leadingText ?? "",
            style: leadingTextStyle,
          ),
        ],
      ).padding(
        EdgeInsets.only(left: 10),
      ),
      centerTitle: true,
      title: Text(
        text ?? '',
        style: style,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
