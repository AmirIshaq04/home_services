import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class DescriptionWidget extends StatelessWidget {
  final String descriptionText;

  const DescriptionWidget(
      {super.key,
      required this.descriptionText,
      required this.skillsTextOne,
      required this.skillsTextTwo,
      required this.skillsTextThree});
  final String skillsTextOne;
  final String skillsTextTwo;
  final String skillsTextThree;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: PrimaryColors.lightGray),
        borderRadius: AppBorderRadius.BORDER_RADIUS_12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(10),
          Text(
            "Description",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 16,
                  color: PrimaryColors.fullBlack,
                ),
          ),
          const Gap(10),
          Text(
            maxLines: 10,
            overflow: TextOverflow.ellipsis,
            descriptionText,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 14,
                  color: PrimaryColors.descriptionTextColor,
                ),
          ),
          const Gap(10),
          Divider(
            thickness: 2,
            color: PrimaryColors.descriptionDivider,
          ),
          const Gap(10),
          Text(
            "Skills",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 16,
                  color: PrimaryColors.fullBlack,
                ),
          ),
          const Gap(10),
          Row(
            children: [
              OrderStatusButton(
                outerPadding: EdgeInsets.zero,
                buttonColor: PrimaryColors.documentscontainerColor,
                text: skillsTextOne,
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: PrimaryColors.selectPaymentTextColor,
                    ),
                borderColor: PrimaryColors.lightGray,
                height: context.height * 0.048,
                padding: EdgeInsets.symmetric(horizontal: 11.0, vertical: 0),
              ),
              const Gap(10),
              OrderStatusButton(
                outerPadding: EdgeInsets.zero,
                buttonColor: PrimaryColors.documentscontainerColor,
                text: skillsTextTwo,
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: PrimaryColors.selectPaymentTextColor,
                    ),
                borderColor: PrimaryColors.lightGray,
                height: context.height * 0.048,
                padding: EdgeInsets.symmetric(horizontal: 11.0, vertical: 0),
              ),
              const Gap(10),
              OrderStatusButton(
                outerPadding: EdgeInsets.zero,
                buttonColor: PrimaryColors.documentscontainerColor,
                text: skillsTextThree,
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: PrimaryColors.selectPaymentTextColor,
                    ),
                borderColor: PrimaryColors.lightGray,
                height: context.height * 0.048,
                padding: EdgeInsets.symmetric(horizontal: 11.0, vertical: 0),
              ),
            ],
          ),
        ],
      ).padding(
        EdgeInsets.symmetric(horizontal: 13.0, vertical: 18.0),
      ),
    );
  }
}
