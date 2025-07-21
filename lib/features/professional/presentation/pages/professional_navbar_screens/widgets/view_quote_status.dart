import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ViewQuoteStatus extends StatelessWidget {
  const ViewQuoteStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PrimaryColors.whiteColor,
        borderRadius: AppBorderRadius.BORDER_RADIUS_12,
        border: Border.all(color: PrimaryColors.lightGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "AC Repair for John D.",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 20,
                  color: PrimaryColors.fullBlack,
                ),
          ),
          const Gap(5),
          Row(
            children: [
              Expanded(
                child: detailsContainer(
                    context: context, text: "Order Id", fieldText: "#1234"),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Quote Status",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 12,
                            color: PrimaryColors.fullBlack,
                          ),
                    ),
                    const Gap(6),
                    Container(
                      margin: EdgeInsets.only(left: 30.0),
                      width: context.width * 0.23,
                      height: context.height * 0.045,
                      decoration: BoxDecoration(
                        color: PrimaryColors.grayScaffoldColor,
                        borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                        border: Border.all(color: PrimaryColors.lightGray),
                      ),
                      child: Center(
                        child: Text(
                          "Accepted",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                  fontSize: 10,
                                  color: PrimaryColors.statusAccepted),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(20),
          Row(
            children: [
              Expanded(
                child: detailsContainer(
                    context: context,
                    text: "Service Type",
                    fieldText: "AC Repair"),
              ),
              const Gap(12),
              Expanded(
                child: detailsContainer(
                    context: context, text: "Quote Amount", fieldText: "\$25"),
              ),
            ],
          ),
          const Gap(20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Submission Date",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 12,
                      color: PrimaryColors.fullBlack,
                    ),
              ),
              const Gap(6),
              FractionallySizedBox(
                widthFactor: 0.45 / (0.45 + 0.45 + 0.05),
                child: Container(
                  height: context.height * 0.045,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: PrimaryColors.whiteColor,
                    borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                    border: Border.all(color: PrimaryColors.lightGray),
                  ),
                  child: Text(
                    "12 Sep 2025",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 10,
                          color: PrimaryColors.fullBlack,
                        ),
                  ),
                ),
              ),
            ],
          ),
          const Gap(20),
          Divider(color: PrimaryColors.viewQuoteDivider),
          const Gap(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "3 of your last 5 quotes were accepted",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: PrimaryColors.deactivateAccountColor,
                    ),
              ),
              GestureDetector(
                onTap: () {
                  navigationService.to(name: Routes.QUOTEANALYTICSSCREEN);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: PrimaryColors.lightGreenColor,
                    border: Border.all(color: PrimaryColors.lightGray),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Icon(
                      CupertinoIcons.chevron_right,
                      size: 15,
                      color: PrimaryColors.servicesHomeColor,
                    ),
                  ),
                ),
              )
            ],
          ),
          const Gap(10),
        ],
      ).padding(
        EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
      ),
    );
  }

  Widget detailsContainer(
      {required BuildContext context,
      required String text,
      required String fieldText}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 12,
                color: PrimaryColors.fullBlack,
              ),
        ),
        const Gap(6),
        Container(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: context.height * 0.045,
          decoration: BoxDecoration(
            color: PrimaryColors.whiteColor,
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
            border: Border.all(color: PrimaryColors.lightGray),
          ),
          child: Text(
            fieldText,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 10,
                  color: PrimaryColors.fullBlack,
                ),
          ),
        ),
      ],
    );
  }
}
