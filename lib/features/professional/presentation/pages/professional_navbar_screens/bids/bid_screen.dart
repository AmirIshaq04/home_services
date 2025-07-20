import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/bids/bids_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/bids/bids_state.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/bid_quote_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class BidScreen extends StatelessWidget {
  const BidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        showBidQuoteCount: true,
        showUnderline: true,
        text: "Bids",
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: 18,
              color: PrimaryColors.darkBlack,
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _tabsWidget(context),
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

  Widget _tabsWidget(BuildContext context) {
    return BlocBuilder<BidsCubit, BidsState>(builder: (context, state) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(20),
          Text(
            "Submit Bids to Get Hired",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 22,
                  color: PrimaryColors.darkBlack,
                ),
          ),
          const Gap(10),
          Text(
            "Browse job requests from users or send your quote to win the job.",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: PrimaryColors.darkBlack,
                ),
          ),
          const Gap(10),
          Container(
              decoration: BoxDecoration(
                color: PrimaryColors.whiteColor,
                border: Border.all(
                  color: PrimaryColors.lightGray,
                ),
                borderRadius: AppBorderRadius.BORDER_RADIUS_22,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OrderStatusButton(
                      onTap: () {
                        context
                            .read<BidsCubit>()
                            .selectButton(SelectedQuoteTab.directRequests);
                      },
                      textStyle: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                            fontSize: 14,
                            color: state.type == SelectedQuoteTab.directRequests
                                ? PrimaryColors.whiteColor
                                : PrimaryColors.rattingColor,
                          ),
                      height: context.height * 0.050,
                      buttonColor: state.type == SelectedQuoteTab.directRequests
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.whiteColor,
                      text: "Direct Requests",
                    ),
                  ),
                  Expanded(
                    child: OrderStatusButton(
                      onTap: () {
                        context
                            .read<BidsCubit>()
                            .selectButton(SelectedQuoteTab.allJobPosts);
                      },
                      height: context.height * 0.050,
                      textStyle: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                            fontSize: 14,
                            color: state.type == SelectedQuoteTab.allJobPosts
                                ? PrimaryColors.whiteColor
                                : PrimaryColors.rattingColor,
                          ),
                      buttonColor: state.type == SelectedQuoteTab.allJobPosts
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.whiteColor,
                      text: "All Job Posts",
                    ),
                  ),
                ],
              ).padding(
                EdgeInsets.symmetric(vertical: 5.0),
              )),
          const Gap(15),
          if (state.type == SelectedQuoteTab.directRequests)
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
          else if (state.type == SelectedQuoteTab.allJobPosts)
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
    });
  }
}
