import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/cupertino.dart';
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
  final BorderRadiusGeometry? borderRadius;
  final double? height;
  final bool isReviewButton;
  const OrderStatusButton({
    super.key,
    required this.text,
    this.isSelected = false,
    this.borderColor,
    this.borderRadius,
    this.isReviewButton = false,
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
    return isReviewButton
        ? Padding(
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
                  borderRadius:
                      borderRadius ?? AppBorderRadius.BORDER_RADIUS_22,
                ),
                child: Padding(
                  padding: padding ?? EdgeInsets.zero,
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ImageView(
                          Assets.images.userProfile.pencil.path,
                          color: PrimaryColors.darkGreenColor,
                          height: 10,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          text,
                          style: textStyle ??
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontSize: 12,
                                    color: textColor,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        : Padding(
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
                  borderRadius:
                      borderRadius ?? AppBorderRadius.BORDER_RADIUS_22,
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
