import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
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
  final bool showUnderline;
  final Color? backgrounColor;
  final bool? showBidQuoteCount;

  const CustomAppBar({
    super.key,
    this.leadingIcon,
    this.text,
    this.showUnderline = false,
    this.leadingIconColor,
    this.leadingText,
    this.backgrounColor,
    this.leadingTextStyle,
    this.trailingIcon,
    this.style,
    this.onTap,
    this.showBidQuoteCount = false,
  });
  @override
  Widget build(BuildContext context) {
    return AppBar(
      bottom: showUnderline
          ? PreferredSize(
              preferredSize: Size.fromHeight(1.0),
              child: Container(
                color: PrimaryColors.lightGray,
                height: 1.0,
              ),
            )
          : null,
      leadingWidth: 100,
      backgroundColor: backgrounColor ?? PrimaryColors.grayScaffoldColor,
      surfaceTintColor: PrimaryColors.grayScaffoldColor,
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
      actions: [
        if (showBidQuoteCount == true)
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: PrimaryColors.whiteColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: PrimaryColors.lightGray),
            ),
            child: Row(
              children: [
                Icon(Icons.account_balance_wallet,
                    size: 18, color: PrimaryColors.fullBlack),
                const SizedBox(width: 5),
                Text(
                  "My Quotes",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: PrimaryColors.fullBlack,
                        fontSize: 10,
                      ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
