import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SubscrptionCard extends StatelessWidget {
  final String topText;
  final String monthText;
  final String subsFee;
  final String oldFee;
  final String bottomText;
  final Function() onTap;
  final Color selectedColor;

  final Color selectedColorContainer;

  const SubscrptionCard(
      {super.key,
      required this.topText,
      required this.monthText,
      required this.onTap,
      required this.subsFee,
      required this.selectedColorContainer,
      required this.selectedColor,
      required this.oldFee,
      required this.bottomText});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: AppBorderRadius.BORDER_RADIUS_12,
          color: PrimaryColors.whiteColor,
          border: Border.all(
            color: selectedColor,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: context.width,
              decoration: BoxDecoration(
                color: selectedColorContainer,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2.0),
                  child: Text(
                    topText,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 10,
                        ),
                  ),
                ),
              ),
            ),
            const Gap(20),
            Text(
              monthText,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 21,
                    color: PrimaryColors.darkBlack,
                  ),
            ),
            Text(
              "Months",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 14,
                    color: PrimaryColors.introductoryText,
                  ),
            ),
            const Gap(10),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "\$ ",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 16,
                          color: PrimaryColors.deactivateAccountColor,
                        ),
                  ),
                  TextSpan(
                    text: subsFee,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 28,
                          color: PrimaryColors.introductoryText,
                        ),
                  ),
                ],
              ),
            ),
            Text(
              oldFee,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 21,
                    color: PrimaryColors.introductoryText,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: PrimaryColors.introductoryText,
                    decorationThickness: 1.5,
                  ),
            ),
            const Gap(15),
            Text(
              textAlign: TextAlign.center,
              bottomText,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 10,
                    color: PrimaryColors.introductoryText,
                  ),
            ),
            const Gap(10),
          ],
        ).padding(
          EdgeInsets.symmetric(
            horizontal: 10.0,
          ),
        ),
      ),
    );
  }
}
