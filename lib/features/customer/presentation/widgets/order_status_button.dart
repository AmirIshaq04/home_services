import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class OrderStatusButton extends StatelessWidget {
  final bool? isSelected;
  final String text;
  final Color? borderColor;
  final Color buttonColor;
  final Function()? onTap;
  final TextStyle? textStyle;
  final Color? textColor;
  final EdgeInsets? padding;
  final EdgeInsets? outerPadding;
  final BorderRadiusGeometry? borderRadius; // 👈 Add this
  final double? height;
  const OrderStatusButton({
    super.key,
    required this.text,
    this.isSelected = false,
    this.borderColor,
    this.borderRadius,
    this.outerPadding,
    this.textStyle,
    this.padding,
    this.height,
    required this.buttonColor,
    this.textColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: outerPadding ??
          const EdgeInsets.symmetric(vertical: 0, horizontal: 5),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: height ?? context.height * 0.04,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: borderColor ?? Colors.transparent),
            color: buttonColor,
            borderRadius: borderRadius ?? AppBorderRadius.BORDER_RADIUS_22,
          ),
          child: Padding(
            padding: padding ?? EdgeInsets.zero,
            child: Text(
              text,
              style: textStyle ??
                  Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 12, color: textColor),
            ),
          ),
        ),
      ),
    );
  }
}
