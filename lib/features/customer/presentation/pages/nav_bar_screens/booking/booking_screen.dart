import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/order_status_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/order_status_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_card_widget.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/create_stripe_account_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/account_link/account_link_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/stripe_feature/stripe_feature_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/stripe_feature/stripe_feature_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  @override
  void initState() {
    super.initState();
    final userId = "68402277fce24cc36309de4c";
    context.read<StripeFeatureCubit>().createStripeAccount(userId: userId);
    context.read<AccountLinkCubit>().accountLink(userId: userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<OrderStatusCubit, OrderStatusState>(
            builder: (context, state) {
          return Column(
            children: [
              const Gap(20),
              Container(
                decoration: BoxDecoration(
                  color: PrimaryColors.whiteColor,
                  borderRadius: AppBorderRadius.BORDER_RADIUS_25,
                  border: Border.all(color: PrimaryColors.lightGray),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 9.0, horizontal: 9.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: OrderStatusButton(
                          onTap: () {
                            context
                                .read<OrderStatusCubit>()
                                .changeTab(OrderTab.completed);
                          },
                          textColor: state.selectedTab == OrderTab.completed
                              ? PrimaryColors.whiteColor
                              : PrimaryColors.darkBlack,
                          buttonColor: state.selectedTab == OrderTab.completed
                              ? PrimaryColors.darkGreenColor
                              : PrimaryColors.whiteColor,
                          text: "Completed",
                        ),
                      ),
                      Expanded(
                        child: OrderStatusButton(
                          onTap: () {
                            context
                                .read<OrderStatusCubit>()
                                .changeTab(OrderTab.awaiting);
                          },
                          textColor: state.selectedTab == OrderTab.awaiting
                              ? PrimaryColors.whiteColor
                              : PrimaryColors.darkBlack,
                          buttonColor: state.selectedTab == OrderTab.awaiting
                              ? PrimaryColors.darkGreenColor
                              : PrimaryColors.whiteColor,
                          text: "Awaiting",
                        ),
                      ),
                      Expanded(
                        child: OrderStatusButton(
                          onTap: () {
                            context
                                .read<OrderStatusCubit>()
                                .changeTab(OrderTab.unsuccessful);
                          },
                          textColor: state.selectedTab == OrderTab.unsuccessful
                              ? PrimaryColors.whiteColor
                              : PrimaryColors.darkBlack,
                          buttonColor:
                              state.selectedTab == OrderTab.unsuccessful
                                  ? PrimaryColors.darkGreenColor
                                  : PrimaryColors.whiteColor,
                          text: "Unsuccessful",
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const Gap(28),
              _buildStatusResults(state.selectedTab),
            ],
          ).padding(
            EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
          );
        }),
      ),
    );
  }

  Widget _buildStatusResults(OrderTab tab) {
    switch (tab) {
      case OrderTab.completed:
        return OrderStatusCardWidget(
          text: "Home Care",
          date: "11/03/2025",
          subText: "Home Cleaning",
          status: "Completed",
          statusTextColor: PrimaryColors.lightGreen,
          statusButtonColor: PrimaryColors.dimGreen,
          name: "Andy Omena",
        );
      case OrderTab.awaiting:
        return OrderStatusCardWidget(
          text: "Home Care",
          date: "11/03/2025",
          subText: "Home Cleaning",
          status: "Awaiting",
          onTap: () {
            navigationService.to(name: Routes.BOOKINGPAYMENTSCREEN);
          },
          statusTextColor: PrimaryColors.awaitingTextColor,
          statusButtonColor: PrimaryColors.awaitingContainerColor,
          name: "Andy Omena",
        );
      case OrderTab.unsuccessful:
        return OrderStatusCardWidget(
          text: "Home Care",
          date: "11/03/2025",
          subText: "Home Cleaning",
          status: "Unsuccessful",
          onTap: () {
            navigationService.to(name: Routes.BOOKINGPAYMENTSCREEN);
          },
          statusTextColor: PrimaryColors.unsuccessfulTextColor,
          statusButtonColor: PrimaryColors.unsuccessfulContainerColor,
          name: "Andy Omena",
        );
    }
  }
}
