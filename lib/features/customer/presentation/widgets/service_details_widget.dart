import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/description_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/rating_widget.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ServiceDetailsWidget extends StatelessWidget {
  final String categoryName;
  final String serviceName;
  final String postedTime;
  final String price;
  final String availability;
  final String description;
  final List<String> skills;
  final Function() onTap;
  final Function() onTapRating;
  final String ratingCount;
  final String reviewsCount;

  const ServiceDetailsWidget({
    super.key,
    required this.categoryName,
    required this.serviceName,
    required this.postedTime,
    required this.price,
    required this.availability,
    required this.description,
    required this.ratingCount,
    required this.reviewsCount,
    required this.skills,
    required this.onTap,
    required this.onTapRating,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ImageView(
          Assets.images.userProfile.servicesDetailsImage.path,
        ),
        const Gap(10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  categoryName,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 20,
                        color: PrimaryColors.selectPaymentTextColor,
                      ),
                ),
                Icon(
                  Icons.more_vert,
                  size: 20,
                  color: PrimaryColors.favoriteColor,
                )
              ],
            ),
            const Gap(10),
            Row(
              children: [
                OrderStatusButton(
                  outerPadding: EdgeInsets.zero,
                  buttonColor: PrimaryColors.whiteColor,
                  text: serviceName,
                  borderColor: PrimaryColors.lightGray,
                  height: context.height * 0.046,
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: PrimaryColors.selectPaymentTextColor,
                      ),
                  padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 0),
                ),
                const Gap(10),
                OrderStatusButton(
                  outerPadding: EdgeInsets.zero,
                  buttonColor: PrimaryColors.whiteColor,
                  text: postedTime,
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: PrimaryColors.selectPaymentTextColor,
                      ),
                  borderColor: PrimaryColors.lightGray,
                  height: context.height * 0.046,
                  padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 0),
                ),
              ],
            ),
            const Gap(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      price,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontSize: 24,
                            color: PrimaryColors.darkGreenColor,
                          ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    OrderStatusButton(
                      outerPadding: EdgeInsets.zero,
                      buttonColor:
                          PrimaryColors.darkGreenColor.withOpacity(0.2),
                      text: availability,
                      textStyle:
                          Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontSize: 12,
                                color: PrimaryColors.selectPaymentTextColor,
                              ),
                      borderColor: PrimaryColors.darkGreenColor,
                      height: context.height * 0.048,
                      padding:
                          EdgeInsets.symmetric(horizontal: 11.0, vertical: 0),
                    ),
                    const Gap(10),
                    Container(
                      padding: EdgeInsets.all(5.0),
                      decoration: BoxDecoration(
                          color: PrimaryColors.whiteColor,
                          shape: BoxShape.circle),
                      child: Icon(
                        Icons.favorite_outline,
                        size: 16,
                        color: PrimaryColors.favoriteColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Gap(10),
            DescriptionWidget(
              descriptionText: description,
              skills: skills,
            ),
            const Gap(15),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: PrimaryColors.lightGray),
                borderRadius: AppBorderRadius.BORDER_RADIUS_12,
              ),
              child: Column(
                children: [
                  RatingWidget(
                    onTap: onTap,
                    ratingCount: ratingCount,
                    reviewsCount: reviewsCount,
                  ),
                  const Gap(30),
                  GestureDetector(
                    onTap: onTapRating,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                          border: Border.all(
                            color: PrimaryColors.lightGray,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Rate this service",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    color: PrimaryColors.lightBlack,
                                  ),
                            ),
                            const Gap(5),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  size: 15,
                                  color: PrimaryColors.starColor,
                                ),
                                const Gap(5),
                                Icon(
                                  Icons.star,
                                  size: 15,
                                  color: PrimaryColors.starColor,
                                ),
                              ],
                            ),
                          ],
                        ).padding(
                          EdgeInsets.symmetric(horizontal: 0, vertical: 5.0),
                        ),
                      ),
                    ),
                  ),
                  const Gap(15),
                  GestureDetector(
                    onTap: onTap,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                          border: Border.all(
                            color: PrimaryColors.lightGray,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "See All Reviews",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    color: PrimaryColors.lightBlack,
                                  ),
                            ),
                            const Gap(5),
                            ImageView(
                              Assets.images.userProfile.open,
                              color: PrimaryColors.favoriteColor,
                              height: context.height * 0.02,
                            ),
                          ],
                        ).padding(
                          EdgeInsets.symmetric(horizontal: 0, vertical: 5.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ).padding(
                EdgeInsets.symmetric(horizontal: 0, vertical: 20.0),
              ),
            ),
            const Gap(15),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: PrimaryColors.lightGray),
                borderRadius: AppBorderRadius.BORDER_RADIUS_12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        child: ImageView(
                          Assets.images.userProfile.richard.path,
                        ),
                      ),
                      const Gap(10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Richard John",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  fontSize: 18,
                                  color: PrimaryColors.selectPaymentTextColor,
                                ),
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 15,
                                color: PrimaryColors.starColor,
                              ),
                              const Gap(5),
                              Text(
                                "4.6",
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(
                                      fontSize: 12,
                                      color:
                                          PrimaryColors.selectPaymentTextColor,
                                    ),
                              ),
                              const Gap(5),
                              Text(
                                "(201 Reviews)",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontSize: 12,
                                      color:
                                          PrimaryColors.selectPaymentTextColor,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  Icon(
                    Icons.more_vert,
                    size: 18,
                    color: PrimaryColors.favoriteColor,
                  )
                ],
              ).padding(
                EdgeInsets.symmetric(horizontal: 10.0, vertical: 20.0),
              ),
            ),
          ],
        ).padding(
          EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
        ),
      ],
    );
  }
}
