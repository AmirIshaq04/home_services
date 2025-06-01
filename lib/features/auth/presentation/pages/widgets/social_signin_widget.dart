import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SocialSigninWidget extends StatelessWidget {
  final String text;
  final String image;
  final Function() onTap;
  const SocialSigninWidget(
      {super.key,
      required this.text,
      required this.image,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: PrimaryColors.whiteColor,
            border: Border.all(color: PrimaryColors.lightGray),
            borderRadius: BorderRadius.circular(31),
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ImageView(image),
                const Gap(10),
                Text(
                  text,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: PrimaryColors.gray700,
                      ),
                ),
              ],
            ),
          ).padding(EdgeInsets.symmetric(horizontal: 0, vertical: 10.0))),
    );
  }
}
