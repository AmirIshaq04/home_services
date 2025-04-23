import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomBookingCard extends StatelessWidget {
  const CustomBookingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PrimaryColors.whiteColor,
        border: Border.all(
          color: PrimaryColors.lightGray,
        ),
        borderRadius: AppBorderRadius.BORDER_RADIUS_12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: PrimaryColors.bookingContainerRowColor,
              borderRadius: AppBorderRadius.BORDER_RADIUS_22,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "04 Nov, 2024",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12, color: PrimaryColors.charcoalGray),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(Icons.circle, size: 4, color: Colors.grey),
                ),
                Text(
                  "10:00 AM",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12, color: PrimaryColors.charcoalGray),
                ),
              ],
            ),
          ),
          const Gap(12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Category",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 12,
                            color: PrimaryColors.paymentFeeColor,
                          ),
                    ),
                    const Gap(3),
                    Text(
                      "Pets",
                      style:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                                color: PrimaryColors.selectPaymentTextColor,
                              ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sub Category",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 12,
                            color: PrimaryColors.paymentFeeColor,
                          ),
                    ),
                    const Gap(3),
                    Text(
                      "Pet Care",
                      style:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                                color: PrimaryColors.selectPaymentTextColor,
                              ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(10),
          Divider(
            color: PrimaryColors.lightGray,
          ),
          const Gap(12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Total Amount",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 12,
                            color: PrimaryColors.paymentFeeColor,
                          ),
                    ),
                    const Gap(3),
                    Text(
                      "\$200",
                      style:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                                color: PrimaryColors.selectPaymentTextColor,
                              ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Status",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 12,
                            color: PrimaryColors.paymentFeeColor,
                          ),
                    ),
                    const Gap(3),
                    Text(
                      "Paid",
                      style:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                                color: PrimaryColors.selectPaymentTextColor,
                              ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(10),
          Divider(
            color: PrimaryColors.lightGray,
          ),
          const Gap(12),
          Text(
            "Instruction",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: PrimaryColors.paymentFeeColor,
                ),
          ),
          const Gap(5),
          Text(
            "Make sure to keep the medicines along.",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: PrimaryColors.selectPaymentTextColor,
                ),
          ),
          const Gap(10),
          Container(
            decoration: BoxDecoration(
              color: PrimaryColors.lightGreenColor,
              borderRadius: AppBorderRadius.BORDER_RADIUS_25,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "John Doe",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 14,
                        color: PrimaryColors.servicesHomeColor,
                      ),
                ),
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: PrimaryColors.darkGreenColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: ImageView(
                      Assets.images.userProfile.message,
                    ),
                  ),
                )
              ],
            ).padding(
              EdgeInsets.only(
                bottom: 5.0,
                top: 5.0,
                left: 8.0,
                right: 5.0,
              ),
            ),
          ),
        ],
      ).padding(
        EdgeInsets.only(left: 15.0, bottom: 10.0, top: 10.0, right: 15.0),
      ),
    );
  }
}
