import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/quote_received_card.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class QuoteReceivedScreen extends StatelessWidget {
  const QuoteReceivedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        leadingIcon: Icons.chevron_left,
        onTap: () => Navigator.pop(context),
        leadingIconColor: const Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: const Color(0xffB8B8B8),
            ),
        text: "Quotes Received",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: const Color(0xff181818),
            ),
      ),
      body: Column(
        children: [
          const Gap(15),
          _body(context),
        ],
      ).padding(const EdgeInsets.symmetric(horizontal: 21.0, vertical: 15.0)),
    );
  }

  Widget _body(BuildContext context) {
    return BlocBuilder<QuoteNavbarCubit, QuoteNavbarCubitState>(
      builder: (context, state) {
        return Expanded(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: PrimaryColors.whiteColor,
                  border: Border.all(color: PrimaryColors.lightGray),
                  borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: OrderStatusButton(
                          onTap: () => context
                              .read<QuoteNavbarCubit>()
                              .selectStaus(QuoteReceivedStatus.awaiting),
                          height: context.height * 0.050,
                          textStyle:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 14,
                                    color: state.statusType ==
                                            QuoteReceivedStatus.awaiting
                                        ? PrimaryColors.whiteColor
                                        : PrimaryColors.rattingColor,
                                  ),
                          buttonColor:
                              state.statusType == QuoteReceivedStatus.awaiting
                                  ? PrimaryColors.darkGreenColor
                                  : PrimaryColors.whiteColor,
                          text: "Awaiting",
                        ),
                      ),
                      Expanded(
                        child: OrderStatusButton(
                          onTap: () => context
                              .read<QuoteNavbarCubit>()
                              .selectStaus(QuoteReceivedStatus.accepted),
                          height: context.height * 0.050,
                          textStyle:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 14,
                                    color: state.statusType ==
                                            QuoteReceivedStatus.accepted
                                        ? PrimaryColors.whiteColor
                                        : PrimaryColors.rattingColor,
                                  ),
                          buttonColor:
                              state.statusType == QuoteReceivedStatus.accepted
                                  ? PrimaryColors.darkGreenColor
                                  : PrimaryColors.whiteColor,
                          text: "Accepted",
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(15),
              Container(
                decoration: BoxDecoration(
                  color: PrimaryColors.whiteColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: PrimaryColors.lightGray),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Home Improvement",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontSize: 18,
                                      color: PrimaryColors.servicesHomeColor,
                                    ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  context
                                      .read<QuoteNavbarCubit>()
                                      .toggleExpansion();
                                },
                                child: Icon(
                                  state.isExpanded
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  color: Colors.black,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                          Gap(10),
                          Text(
                            "I need home improvement services.",
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontSize: 14,
                                      color: PrimaryColors.servicesHomeColor,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    if (state.isExpanded)
                      Column(
                        children: const [
                          QuoteReceivedCard(),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
