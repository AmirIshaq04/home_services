import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/calendar_booking/calendar_booking_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/calendar_booking/calendar_booking_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/payment_method_widget.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_state.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/widgets/payment_bottom_sheet.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/snack_bar_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalendarBookingPaymentScreen extends StatelessWidget {
  final DateTime selectedDate;
  final String selectedTime;

  const CalendarBookingPaymentScreen({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<CreatePaymentIntentCubit, CreatePaymentIntentState>(
          listener: (context, state) {
            if (state is CreatePaymentIntentFailure) {
              SnackBarHelper.show(context, state.message,
                  backgroundColor: PrimaryColors.lightGray);
            } else if (state is CreatePaymentIntentSuccess) {
              context.read<CalendarBookingCubit>().createCalendarBooking(
                    customerId: "68402277fce24cc36309de4c",
                    providerId: "685906991d26d5bd7157c34f",
                    serviceId: "684fc57e18570a5c20a31e4e",
                    type: "calendar",
                    startTime: selectedTime,
                    instructions: "from mobile",
                    startDate: selectedDate,
                    endDate: selectedDate,
                    amount: "20",
                    stripePaymentIntentId: state.stripePaymentIntentId,
                  );
            }
          },
        ),
        BlocListener<CalendarBookingCubit, CalendarBookingState>(
          listener: (context, state) {
            if (state is CalendarBookingSuccess) {
              SnackBarHelper.show(context, "Your Booking has been confirmed!",
                  backgroundColor: PrimaryColors.lightGray);
            } else if (state is CalendarBookingCalendarState) {
              final errorMessage =
                  context.read<CalendarBookingCubit>().bookingErrorMessage;
              if (errorMessage != null) {
                SnackBarHelper.show(context, errorMessage.toString(),
                    backgroundColor: Colors.redAccent);
              }
            }
          },
        ),
      ],
      child: BlocBuilder<CalendarBookingCubit, CalendarBookingState>(
        builder: (context, bookingState) {
          final isLoading = bookingState is CalendarBookingLoading;

          return Scaffold(
            backgroundColor: PrimaryColors.grayScaffoldColor,
            appBar: CustomAppBar(
              leadingIcon: Icons.chevron_left,
              onTap: () {
                Navigator.pop(context);
              },
              leadingIconColor: const Color(0xffB8B8B8),
              leadingText: "Back",
              leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 16,
                    color: const Color(0xffB8B8B8),
                  ),
              text: "Payment Methods",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 18,
                    color: const Color(0xff181818),
                  ),
            ),
            body: Stack(
              children: [
                Column(
                  children: [
                    PaymentMethodWidget(
                      serviceFee: "\$200",
                      bookingFee: "\$2",
                      totalFee: "\$200",
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) {
                            return PaymentBottomSheet(
                              totalFee: "202",
                              onPayTap: () {
                                Navigator.pop(context);
                                context
                                    .read<CreatePaymentIntentCubit>()
                                    .startStripePayment(
                                      serviceId: "684fc57e18570a5c20a31e4e",
                                      amount: "202.00",
                                      userId: "685906031d26d5bd7157c346",
                                      providerId: "685906991d26d5bd7157c34f",
                                    );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
                if (isLoading)
                  Container(
                    color: Colors.black.withOpacity(0.4),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: PrimaryColors.darkGreenColor,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
