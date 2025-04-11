import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class OrderStatusButton extends StatelessWidget {
  final bool isSelected;
  final String text;
  final Color buttonColor;
  final Function() onTap;
  final Color textColor;
  const OrderStatusButton({
    super.key,
    required this.text,
    this.isSelected = false,
    required this.buttonColor,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 5),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: context.height * 0.04,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: buttonColor,
            borderRadius: AppBorderRadius.BORDER_RADIUS_22,
          ),
          child: Text(
            text,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontSize: 12, color: textColor),
          ),
        ),
      ),
    );
  }
}
