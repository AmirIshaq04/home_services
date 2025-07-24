import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/widgets/button.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SuccessWidget extends StatelessWidget {
  final String text;
  final String haederText;
  final String? buttonText;
  final String? image;
  final double? height;
  final double? width;
  final TextStyle? headerTextStyle;
  final VoidCallback? onTap;
  const SuccessWidget(
      {super.key,
      this.height,
      this.width,
      required this.text,
      this.headerTextStyle,
      this.image,
      required this.haederText,
      this.onTap,
      this.buttonText});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ImageView(
                  image ?? Assets.images.userProfile.otpSuccessP.path,
                  height: height ?? context.height * 0.3,
                  width: width ?? context.width * 0.5,
                ),
                const Gap(30),
                Text(
                  textAlign: TextAlign.center,
                  haederText,
                  style: headerTextStyle ??
                      Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontSize: 36, color: PrimaryColors.darkGreenColor),
                ),
                const Gap(10),
                Text(
                  textAlign: TextAlign.center,
                  text,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 15,
                        color: PrimaryColors.lightBlack,
                      ),
                ),
              ],
            ),
          ),
        ),
        if (buttonText != null && onTap != null)
          ButtonWidget(
            borderRadius: 31,
            color: Color(0xff12CCB7),
            label: buttonText ?? "",
            onTap: onTap!,
          ),
      ],
    ).padding(
      EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
    );
  }
}
