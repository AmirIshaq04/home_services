import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ServicesWidget extends StatelessWidget {
  final String text;
  final Function()? onTap;
  const ServicesWidget({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              text,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    color: PrimaryColors.darkBlack,
                  ),
            ),
          ],
        ),
        Row(
          children: [
            InkWell(
              onTap: onTap,
              child: Text(
                "See All",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: PrimaryColors.darkGreenColor,
                      fontSize: 12,
                    ),
              ),
            ),
            const Gap(5),
            Icon(
              Icons.arrow_forward_ios,
              size: 12,
              color: PrimaryColors.darkGreenColor,
            )
          ],
        ),
      ],
    );
  }
}
