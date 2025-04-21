import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class CompletionRequestScreen extends StatelessWidget {
  const CompletionRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: PrimaryColors.grayScaffoldColor,
        appBar: CustomAppBar(
          leadingIcon: Icons.chevron_left,
          onTap: () {
            Navigator.pop(context);
          },
          leadingIconColor: Color(0xffB8B8B8),
          leadingText: "Back",
          leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 16,
                color: Color(0xffB8B8B8),
              ),
          text: "Completion Requests",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 18,
                color: Color(0xff181818),
              ),
        ),
        body: Column(
          children: [
            const Gap(20),
            _body(context),
          ],
        ));
  }

  Widget _body(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21.0, vertical: 10.0),
      child: BlocBuilder<QuoteNavbarCubit, QuoteNavbarCubitState>(
          builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
            color: PrimaryColors.whiteColor,
            borderRadius: AppBorderRadius.BORDER_RADIUS_12,
            border: Border.all(color: PrimaryColors.lightGray),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        "Andy Omena",
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 16,
                                  color: PrimaryColors.servicesHomeColor,
                                ),
                      ),
                      const Gap(15),
                      Icon(
                        Icons.star,
                        size: 18,
                        color: PrimaryColors.starColor,
                      ),
                      const Gap(5),
                      Text(
                        "4.6",
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 14,
                                  color: PrimaryColors.descriptionTextColor,
                                ),
                      ),
                      const Gap(5),
                      Text(
                        "(201)",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              color: PrimaryColors.descriptionTextColor,
                            ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 230, 236, 237),
                          borderRadius: AppBorderRadius.BORDER_RADIUS_4,
                          border: Border.all(color: PrimaryColors.darkPurple),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 4,
                            right: 4,
                            bottom: 2,
                            top: 2,
                          ),
                          child: GestureDetector(
                            onTap: () {},
                            child: Text(
                              "View",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontSize: 10,
                                    color: PrimaryColors.darkPurple,
                                  ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
              const Gap(10),
              Text(
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                "Best Home cleaning company which provides services.",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                      color: PrimaryColors.servicesHomeColor,
                    ),
              ),
              const Gap(15),
              Row(
                children: [
                  Expanded(
                    child: OrderStatusButton(
                      outerPadding: EdgeInsets.zero,
                      onTap: () {
                        context
                            .read<QuoteNavbarCubit>()
                            .selectType(QuoteAcceptedOptions.refuse);
                      },
                      borderColor: PrimaryColors.lightGray,
                      textStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 16,
                                color: state.type == QuoteAcceptedOptions.refuse
                                    ? PrimaryColors.whiteColor
                                    : PrimaryColors.servicesHomeColor,
                              ),
                      height: context.height * 0.056,
                      buttonColor: state.type == QuoteAcceptedOptions.refuse
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.grayScaffoldColor,
                      text: "Refuse",
                    ),
                  ),
                  Gap(10),
                  Expanded(
                    child: OrderStatusButton(
                      outerPadding: EdgeInsets.zero,
                      onTap: () {
                        context
                            .read<QuoteNavbarCubit>()
                            .selectType(QuoteAcceptedOptions.complete);
                      },
                      borderColor: PrimaryColors.lightGray,
                      height: context.height * 0.056,
                      textStyle: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                            fontSize: 16,
                            color: state.type == QuoteAcceptedOptions.complete
                                ? PrimaryColors.whiteColor
                                : PrimaryColors.servicesHomeColor,
                          ),
                      buttonColor: state.type == QuoteAcceptedOptions.complete
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.grayScaffoldColor,
                      text: "Complete",
                    ),
                  ),
                ],
              ),
            ],
          ).padding(
            EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
          ),
        );
      }),
    );
  }
}
