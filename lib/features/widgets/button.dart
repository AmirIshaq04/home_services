import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  final String label;
  final Function() onTap;
  TextStyle? style;
  final Color? color;
  double borderRadius;
  double? fontSize;
  ButtonWidget(
      {super.key,
      required this.label,
      required this.onTap,
      this.fontSize,
      this.color,
      this.style,
      this.borderRadius = 9});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    style ??= theme.textTheme.titleMedium?.copyWith(
      color: Colors.white,
    );
    return Container(
      width: context.width,
      height: 52,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Text(
        label,
        style: theme.textTheme.titleMedium
            ?.copyWith(color: Colors.white, fontSize: fontSize),
      ).center(),
    ).onTap(onTap: onTap, borderRadius: AppBorderRadius.BORDER_RADIUS_9);
  }
}
