import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class RatingWidget extends StatelessWidget {
  final Function() onTap;
  final String ratingCount;
  final String reviewsCount;
  const RatingWidget(
      {super.key,
      required this.onTap,
      required this.ratingCount,
      required this.reviewsCount});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Column(
              children: [
                Text(
                  ratingCount,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 32,
                        color: PrimaryColors.rattingColor,
                      ),
                ),
                RatingBar(
                  size: 18,
                  filledIcon: Icons.star,
                  emptyIcon: Icons.star_border,
                  onRatingChanged: (value) => debugPrint('$value'),
                  initialRating: 3,
                  maxRating: 5,
                ),
                Text(
                  reviewsCount,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 16,
                        color: PrimaryColors.rattingColor,
                      ),
                ),
              ],
            ),
            const Gap(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LinearProgressIndicator(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                    minHeight: context.height * 0.0080,
                    value: 1,
                    backgroundColor: PrimaryColors.ratingBarColor,
                    valueColor: AlwaysStoppedAnimation(PrimaryColors.starColor),
                  ),
                  const Gap(8),
                  LinearProgressIndicator(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                    minHeight: context.height * 0.0080,
                    value: 0.3,
                    backgroundColor: PrimaryColors.ratingBarColor,
                    valueColor: AlwaysStoppedAnimation(PrimaryColors.starColor),
                  ),
                  const Gap(8),
                  LinearProgressIndicator(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                    minHeight: context.height * 0.0080,
                    value: 0.2,
                    backgroundColor: PrimaryColors.ratingBarColor,
                    valueColor: AlwaysStoppedAnimation(PrimaryColors.starColor),
                  ),
                  const Gap(8),
                  LinearProgressIndicator(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                    minHeight: context.height * 0.0080,
                    value: 0.7,
                    backgroundColor: PrimaryColors.ratingBarColor,
                    valueColor: AlwaysStoppedAnimation(PrimaryColors.starColor),
                  ),
                  const Gap(8),
                  LinearProgressIndicator(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                    minHeight: context.height * 0.0080,
                    value: 0.9,
                    backgroundColor: PrimaryColors.ratingBarColor,
                    valueColor: AlwaysStoppedAnimation(PrimaryColors.starColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ).padding(EdgeInsets.only(left: 20.0, right: 20.0));
  }
}
