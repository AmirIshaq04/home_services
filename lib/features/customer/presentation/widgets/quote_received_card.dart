import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class QuoteReceivedCard extends StatelessWidget {
  const QuoteReceivedCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: PrimaryColors.quoteReceivedExpandedCardColor,
        borderRadius: AppBorderRadius.BORDER_RADIUS_8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: PrimaryColors.whiteColor,
              borderRadius: AppBorderRadius.BORDER_RADIUS_22,
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
              child: Text(
                "Home Cleaning",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      color: PrimaryColors.servicesHomeColor,
                    ),
              ),
            ),
          ),
          const Gap(10),
          Text(
            "Best Home cleaning company which provides services.",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 14,
                  color: PrimaryColors.servicesHomeColor,
                ),
          ),
          const Gap(10),
          Row(
            children: [
              Text(
                "Andy Omena",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.servicesHomeColor,
                    ),
              ),
              Icon(Icons.star, color: PrimaryColors.starColor, size: 16),
              const SizedBox(width: 4),
              Text(
                "4.6",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 14,
                      color: PrimaryColors.lightPurpleColor,
                    ),
              ),
              const Gap(10),
              Text(
                "(20)",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14,
                      color: PrimaryColors.lightPurpleColor,
                    ),
              ),
              const Spacer(),
              Container(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 230, 236, 237),
                  borderRadius: AppBorderRadius.BORDER_RADIUS_4,
                  border: Border.all(color: PrimaryColors.darkPurple),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 6,
                    right: 6,
                    bottom: 2,
                    top: 2,
                  ),
                  child: GestureDetector(
                    onTap: () {},
                    child: Text(
                      "View",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 10,
                            color: PrimaryColors.darkPurple,
                          ),
                    ),
                  ),
                ),
              )
            ],
          ),
          const Gap(20),
          BlocBuilder<QuoteNavbarCubit, QuoteNavbarCubitState>(
              builder: (context, state) {
            return Row(
              children: [
                Expanded(
                  child: OrderStatusButton(
                    outerPadding: EdgeInsets.zero,
                    onTap: () {
                      context
                          .read<QuoteNavbarCubit>()
                          .selectAwaitingStatusOption(
                              AwaitingQuoteStatus.reject);
                    },
                    borderColor: PrimaryColors.lightGray,
                    textStyle:
                        Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: 16,
                              color: state.awaitingQuoteStatus ==
                                      AwaitingQuoteStatus.reject
                                  ? PrimaryColors.whiteColor
                                  : PrimaryColors.servicesHomeColor,
                            ),
                    height: context.height * 0.052,
                    buttonColor:
                        state.awaitingQuoteStatus == AwaitingQuoteStatus.reject
                            ? PrimaryColors.darkGreenColor
                            : PrimaryColors.grayScaffoldColor,
                    text: "Reject",
                  ),
                ),
                Gap(5),
                Expanded(
                  child: OrderStatusButton(
                    outerPadding: EdgeInsets.zero,
                    onTap: () {
                      context
                          .read<QuoteNavbarCubit>()
                          .selectAwaitingStatusOption(
                              AwaitingQuoteStatus.accept);
                    },
                    borderColor: PrimaryColors.lightGray,
                    height: context.height * 0.052,
                    textStyle:
                        Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: 16,
                              color: state.awaitingQuoteStatus ==
                                      AwaitingQuoteStatus.accept
                                  ? PrimaryColors.whiteColor
                                  : PrimaryColors.servicesHomeColor,
                            ),
                    buttonColor:
                        state.awaitingQuoteStatus == AwaitingQuoteStatus.accept
                            ? PrimaryColors.darkGreenColor
                            : PrimaryColors.grayScaffoldColor,
                    text: "Accept",
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
