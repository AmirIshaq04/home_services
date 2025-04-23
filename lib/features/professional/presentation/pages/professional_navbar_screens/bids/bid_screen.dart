import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/bid_quote_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class BidScreen extends StatelessWidget {
  const BidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        showUnderline: true,
        text: "Bids",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: PrimaryColors.darkBlack,
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _body(context),
          ],
        ).padding(
          EdgeInsets.symmetric(
            vertical: 10.0,
            horizontal: 21.0,
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(20),
        Text(
          "Bids to be Hired",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 22,
                color: PrimaryColors.darkBlack,
              ),
        ),
        const Gap(10),
        Text(
          "Here you can see service request from users, compare their needs and select the best fit.",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: PrimaryColors.darkBlack,
              ),
        ),
        const Gap(20),
        ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          itemCount: 10,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: BidQuoteWidget(),
            );
          },
        )
      ],
    );
  }
}
