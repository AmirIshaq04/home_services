import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class BidQuoteWidget extends StatelessWidget {
  const BidQuoteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            spreadRadius: 1,
            offset: Offset(0, 3),
          ),
        ],
        color: PrimaryColors.whiteColor,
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.0),
              child: Text(
                "04 Nov, 2024",
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontSize: 12, color: PrimaryColors.charcoalGray),
              ),
            ),
          ),
          const Gap(8),
          Text(
            "IT & Graphic Design",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 18,
                  color: PrimaryColors.darkBlack,
                ),
          ),
          const Gap(10),
          Text(
            "I need a freelance who is IT Specialist and graphic design.",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                  color: PrimaryColors.darkBlack,
                ),
          ),
          const Gap(13),
          Divider(
            color: PrimaryColors.lightGray,
          ),
          const Gap(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    "Andy Dosa",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 14,
                          color: PrimaryColors.darkBlack,
                        ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    color: PrimaryColors.darkBlack,
                  ),
                  const Gap(5),
                  Text(
                    "Chicago, USA",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 14,
                          color: PrimaryColors.darkBlack,
                        ),
                  ),
                ],
              ),
            ],
          ),
          const Gap(12),
          OrderStatusButton(
            onTap: () {
              navigationService.to(name: Routes.SUBSCRIPTIONSCREEN);
            },
            outerPadding: EdgeInsets.zero,
            buttonColor: PrimaryColors.darkGreenColor.withOpacity(0.2),
            text: "Send Quote",
            textColor: PrimaryColors.darkGreenColor,
          )
        ],
      ).padding(
        EdgeInsets.symmetric(horizontal: 11.0, vertical: 12.0),
      ),
    );
  }
}
