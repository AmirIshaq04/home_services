import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:gap/gap.dart';

class QuoteAnalyticsScreen extends StatelessWidget {
  const QuoteAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: CustomAppBar(
        backgrounColor: PrimaryColors.whiteColor,
        leadingIcon: Icons.chevron_left,
        onTap: () {
          Navigator.pop(context);
        },
        leadingIconColor: const Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: PrimaryColors.lightBlack,
            ),
        text: "Key Insights",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: PrimaryColors.darkBlack,
            ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Advanced Quote Insights',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontSize: 22, color: PrimaryColors.greyBlackColor),
            ),
            const Gap(16),
            _quoteAcceptanceCard(context),
            const Gap(16),
            _timeToBookingCard(context),
            const Gap(16),
            _smartQuoteTipCard(context),
          ],
        ),
      ),
    );
  }
}

Widget _quoteAcceptanceCard(BuildContext context) {
  return Container(
    decoration: BoxDecoration(
      color: PrimaryColors.whiteColor,
      borderRadius: AppBorderRadius.BORDER_RADIUS_8,
      border: Border.all(
        color: PrimaryColors.lightGray,
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quote Acceptance Rate',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontSize: 20, color: PrimaryColors.greyBlackColor),
          ),
          const Gap(5),
          Text(
            "You've sent 12 quotes: 9 accepted 3 rejected",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 14, color: PrimaryColors.deactivateAccountColor),
          ),
          const SizedBox(height: 16),
          Text(
            '75%',
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(fontSize: 32, color: PrimaryColors.graphPercentage),
          ),
          const Gap(10),
          SizedBox(
            height: context.height * 0.2,
            child: LineChart(
              LineChartData(
                lineTouchData: LineTouchData(enabled: false),
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      FlSpot(0, 50),
                      FlSpot(1, 68),
                      FlSpot(2, 75),
                      FlSpot(3, 75),
                      FlSpot(4, 60),
                      FlSpot(5, 72),
                    ],
                    isCurved: true,
                    color: Colors.teal,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(show: false),
                  ),
                ],
              ),
            ),
          ),
          const Gap(8),
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: PrimaryColors.lightGreenColor,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: ImageView(
                    Assets.images.professional.analytics.path,
                    height: context.height * 0.013,
                  ),
                ),
              ),
              SizedBox(width: 6),
              Text(
                '+2.6% ',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 14, color: PrimaryColors.graphPercentage),
              ),
              Text(
                'than last week',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontSize: 14, color: PrimaryColors.lightPurple),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _timeToBookingCard(BuildContext context) {
  return Container(
    decoration: BoxDecoration(
      color: PrimaryColors.whiteColor,
      borderRadius: AppBorderRadius.BORDER_RADIUS_8,
      border: Border.all(
        color: PrimaryColors.lightGray,
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Time to Booking',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontSize: 20, color: PrimaryColors.fullBlack),
          ),
          const Gap(6),
          Text(
            "Your quotes are accepted within 6hrs (avg)",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 14, color: PrimaryColors.deactivateAccountColor),
          ),
          const Gap(12),
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: PrimaryColors.lightGreenColor,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: ImageView(
                    Assets.images.professional.analytics.path,
                    height: context.height * 0.013,
                  ),
                ),
              ),
              SizedBox(width: 6),
              Text.rich(
                TextSpan(
                  text: 'Top ',
                  style: TextStyle(color: PrimaryColors.lightPurple),
                  children: [
                    TextSpan(
                      text: '10% ',
                      style: TextStyle(color: PrimaryColors.graphPercentage),
                    ),
                    TextSpan(
                      text: 'providers: ',
                      style: TextStyle(color: PrimaryColors.lightPurple),
                    ),
                    TextSpan(
                      text: '3 hours',
                      style: TextStyle(color: PrimaryColors.greyBlackColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _smartQuoteTipCard(BuildContext context) {
  return Container(
    decoration: BoxDecoration(
      color: PrimaryColors.whiteColor,
      borderRadius: AppBorderRadius.BORDER_RADIUS_8,
      border: Border.all(
        color: PrimaryColors.lightGray,
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: PrimaryColors.grayScaffoldColor,
              borderRadius: AppBorderRadius.BORDER_RADIUS_8,
              border: Border.all(
                color: PrimaryColors.lightGray,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ImageView(
                Assets.images.professional.quotetip.path,
                height: context.height * 0.03,
              ),
            ),
          ),
          const Gap(10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Smart Quote Tip',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 20, color: PrimaryColors.greyBlackColor),
                ),
                const Gap(5),
                Text(
                  'Quotes under \$200 in your category get accepted 2x more often.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      color: PrimaryColors.deactivateAccountColor),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
