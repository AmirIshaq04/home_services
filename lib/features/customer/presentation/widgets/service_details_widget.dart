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
  const ServiceDetailsWidget({super.key});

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
                  "Professional Home Cleaner",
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
                  text: "Cleaning",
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
                  text: "1 minutes ago",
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
                      "\$89.99",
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
                      text: "Available ",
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
              descriptionText:
                  "Le Lorem Ipsum est simplement du faux texte les tse employé dans la composion et les es mise en page avant impression. Le Lorem Ipsum tues est lete faux texte standard de l’imprimerie depuis.Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam viverra turpis a mi interdum estedictum at ut est. Etiam pulvinar, esorci et dignissim ultrices, mauris felis varius ipsum, at convallis felis estturpis lorem id nunc. Nulla tempus sodales arcu, sodales este geste enim tempor ai. Nam viverra esturna eu metus venenatis pellentesque. Aliquam bibendum, risus ac varius accumsan, nisi leo tincidunt leo, dessit amet consequat odio eros ut nisi. Suspendisse porta est justo at convallis tempus.",
              skillsTextOne: "Plumber",
              skillsTextTwo: "Cleaning",
              skillsTextThree: "Fixing",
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
                  RatingWidget(),
                  const Gap(15),
                  Padding(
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
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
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
                  )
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
