import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SeeAllReviewsWidget extends StatelessWidget {
  final String providerName;
  final String profileTitle;
  final double ratingCount;
  final String postedTime;
  final String review;
  final String image;
  final double initialRating;
  final int maxRating;
  const SeeAllReviewsWidget(
      {super.key,
      required this.providerName,
      required this.profileTitle,
      required this.ratingCount,
      required this.image,
      required this.initialRating,
      required this.maxRating,
      required this.postedTime,
      required this.review});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 15,
                  child: ImageView(image),
                ),
                const Gap(10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      providerName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 16,
                            color: PrimaryColors.charcoalGray,
                          ),
                    ),
                    Text(
                      profileTitle,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 12,
                            color: PrimaryColors.reviewsJobTitle,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                Icon(
                  Icons.more_vert,
                  size: 18,
                  color: PrimaryColors.reviewsJobTitle,
                ),
              ],
            ),
          ],
        ),
        const Gap(10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                RatingBar(
                  size: 18,
                  filledIcon: Icons.star,
                  emptyIcon: Icons.star_border,
                  onRatingChanged: null,
                  initialRating: initialRating.toDouble(),
                  maxRating: maxRating,
                ),
                const Gap(5),
                Text(
                  ratingCount.toString(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 12,
                        color: PrimaryColors.selectPaymentTextColor,
                      ),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  postedTime,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: PrimaryColors.selectPaymentTextColor,
                      ),
                ),
              ],
            ),
          ],
        ),
        const Gap(10),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            textAlign: TextAlign.left,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            review,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                  color: PrimaryColors.selectPaymentTextColor,
                ),
          ),
        ),
      ],
    ).padding(
      EdgeInsets.only(left: 20.0, right: 20.0),
    );
  }
}
