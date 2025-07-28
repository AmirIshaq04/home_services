import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/recurring_booking/recurring_booking_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/recurring_booking/recurring_booking_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/payment_summary.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/profile_setup_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

enum BookingType { instant, calendar, recurring }

class CalendarScreenWidget extends StatelessWidget {
  final Function() onTap;
  final bool isRecurring;
  final BookingType bookingType;
  final DateTime? selectedDay;
  final DateTime focusDay;
  final String? selectedTime;
  final List<String> timeSlots;
  final void Function(DateTime, DateTime) onDateSelected;
  final void Function(String) onTimeSelected;
  final TextEditingController instructionsController;
  final TextEditingController? summaryController;
  const CalendarScreenWidget({
    super.key,
    required this.onTap,
    this.isRecurring = false,
    required this.bookingType,
    required this.selectedDay,
    required this.focusDay,
    required this.selectedTime,
    required this.timeSlots,
    required this.onDateSelected,
    required this.onTimeSelected,
    required this.instructionsController,
    this.summaryController,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RecurringBookingCubit>();
    return SingleChildScrollView(
      controller: cubit.scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _body(context),
          const Gap(15),
          _footer(context),
          Gap(20),
          Container(
            decoration: BoxDecoration(
              color: PrimaryColors.whiteColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  offset: Offset(0, -3),
                  blurRadius: 6,
                ),
              ],
            ),
            child: PaymentSummary(
                serviceFee: "\$2",
                bookingFee: "\$200",
                totalFee: "\$202",
                onSendRequest: onTap),
          )
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(10),
        Text(
          "Select Date",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 20,
                color: PrimaryColors.selectPaymentTextColor,
              ),
        ),
        const Gap(15),
        Container(
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
            border: Border.all(
              color: PrimaryColors.lightGray,
            ),
          ),
          child: TableCalendar(
            enabledDayPredicate: (day) {
              final now = DateTime.now();
              final today = DateTime(now.year, now.month, now.day);
              final dateOnly = DateTime(day.year, day.month, day.day);
              switch (bookingType) {
                case BookingType.instant:
                  return dateOnly.isAtSameMomentAs(today);
                case BookingType.calendar:
                  return dateOnly.isAfter(today);
                case BookingType.recurring:
                  return dateOnly.isAtSameMomentAs(today) ||
                      dateOnly.isAfter(today);
              }
            },
            firstDay: DateTime.utc(2010, 10, 16),
            lastDay: DateTime.utc(2030, 3, 14),
            focusedDay: focusDay,
            selectedDayPredicate: (day) => isSameDay(selectedDay, day),
            onDaySelected: onDateSelected,
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: TextStyle(
                color: PrimaryColors.calendarDatesColor,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              leftChevronIcon: Icon(
                Icons.chevron_left,
                color: PrimaryColors.calendarDatesColor,
              ),
              rightChevronIcon: Icon(
                Icons.chevron_right,
                color: PrimaryColors.calendarDatesColor,
              ),
            ),
            calendarStyle: CalendarStyle(
              defaultTextStyle:
                  TextStyle(color: PrimaryColors.calendarDatesColor),
              todayDecoration: BoxDecoration(
                color: PrimaryColors.darkGreenColor,
                shape: BoxShape.circle,
              ),
              selectedTextStyle: TextStyle(color: PrimaryColors.whiteColor),
              selectedDecoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              outsideDaysVisible: false,
            ),
          ),
        ),
        const Gap(20),
        Text(
          "Select Time",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 20,
                color: PrimaryColors.selectPaymentTextColor,
              ),
        ),
        const Gap(15),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: timeSlots.map((time) {
              final isSelected = selectedTime == time;
              return GestureDetector(
                onTap: () => onTimeSelected(time),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? PrimaryColors.darkGreenColor
                        : PrimaryColors.whiteColor,
                    borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                    border: Border.all(
                      color: isSelected
                          ? PrimaryColors.darkGreenColor
                          : PrimaryColors.lightBlack,
                    ),
                  ),
                  child: Text(
                    time,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        if (isRecurring) ...[
          const Gap(15),
          recurringWidget(context),
        ],
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
    );
  }

  Widget _footer(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Service Details",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 20,
                color: PrimaryColors.selectPaymentTextColor,
              ),
        ),
        const Gap(10),
        Container(
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
            color: PrimaryColors.whiteColor,
            border: Border.all(
              color: PrimaryColors.lightGray,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Category",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 18,
                          color: PrimaryColors.paymentFeeColor,
                        ),
                  ),
                  Text(
                    "Pets",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 18,
                          color: PrimaryColors.paymentFeeColor,
                        ),
                  ),
                ],
              ),
              const Gap(10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Sub-Category",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 18,
                          color: PrimaryColors.paymentFeeColor,
                        ),
                  ),
                  Text(
                    "Pets Care",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 18,
                          color: PrimaryColors.paymentFeeColor,
                        ),
                  ),
                ],
              ),
            ],
          ).padding(
            EdgeInsets.symmetric(horizontal: 13.0, vertical: 10.0),
          ),
        ),
        const Gap(10),
        Text(
          "Specific Instructions",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 20,
                color: PrimaryColors.selectPaymentTextColor,
              ),
        ),
        const Gap(10),
        Container(
          decoration: BoxDecoration(
            color: PrimaryColors.whiteColor,
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          ),
          child: TextField(
            controller: instructionsController,
            style: TextStyle(color: PrimaryColors.darkBlack),
            cursorColor: PrimaryColors.paymentFeeColor,
            cursorHeight: 18,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Write instructions",
              hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: PrimaryColors.paymentFeeColor, fontSize: 14),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: PrimaryColors.lightGray),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: PrimaryColors.lightGray),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: PrimaryColors.lightGray),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: PrimaryColors.lightGray),
              ),
            ),
          ),
        ),
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
    );
  }

  Widget recurringWidget(BuildContext context) {
    final cubit = context.read<RecurringBookingCubit>();
    return BlocBuilder<RecurringBookingCubit, RecurringBookingState>(
        builder: (context, state) {
      if (state is RecurringBookingCalendarState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Repeat booking",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 20,
                        color: PrimaryColors.selectPaymentTextColor,
                      ),
                ),
                Transform.scale(
                  scale: 0.6,
                  child: Switch(
                    value: state.isRecurring,
                    onChanged: cubit.toggleRecurring,
                    activeTrackColor: PrimaryColors.darkGreenColor,
                    inactiveTrackColor: PrimaryColors.inActiveSwitchColor,
                    thumbColor: WidgetStateProperty.all(Colors.white),
                  ),
                ),
              ],
            ),
            if (state.isRecurring) ...[
              const Gap(10),
              turnRepeatingModeOn(context),
            ]
          ],
        );
      }
      return SizedBox.shrink();
    });
  }

  Widget turnRepeatingModeOn(BuildContext context) {
    final cubit = context.read<RecurringBookingCubit>();
    final state = cubit.state;
    final currentState = state as RecurringBookingCalendarState;
    return Container(
      decoration: BoxDecoration(
        color: PrimaryColors.whiteColor,
        borderRadius: AppBorderRadius.BORDER_RADIUS_8,
        border: Border.all(
          color: PrimaryColors.lightGray,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Repeat',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12,
                          color: PrimaryColors.recurringDropdownText,
                        ),
                  ),
                  const Gap(5),
                  SizedBox(
                    height: context.height * 0.065,
                    width: context.width * 0.38,
                    child: DropdownButtonFormField<String>(
                      dropdownColor: PrimaryColors.whiteColor,
                      focusColor: PrimaryColors.whiteColor,
                      icon: Icon(
                        Icons.expand_more,
                        color: PrimaryColors.paymentFeeColor,
                      ),
                      hint: Text(
                        'Occurance',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 14,
                                  color: PrimaryColors.recurringDropdownText,
                                ),
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: PrimaryColors.whiteColor,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                          borderSide: BorderSide(
                            color: PrimaryColors.lightGray,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                          borderSide: BorderSide(
                            color: PrimaryColors.lightGray,
                          ),
                        ),
                        hintStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: PrimaryColors.darkBlack,
                                ),
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      ),
                      value: state.frequency,
                      items: cubit.frequencyOptions.map((item) {
                        return DropdownMenuItem<String>(
                          value: item,
                          child: Text(
                            item,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontSize: 14,
                                  color: PrimaryColors.recurringDropdownText,
                                ),
                          ),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        if (newValue != null) {
                          cubit.setFrequency(newValue);
                        }
                      },
                    ),
                  ),
                ],
              ),
              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     Text(
              //       'Every',
              //       style: Theme.of(context).textTheme.bodySmall?.copyWith(
              //             fontSize: 12,
              //             color: PrimaryColors.recurringDropdownText,
              //           ),
              //     ),
              //     const Gap(5),
              //     SizedBox(
              //       height: context.height * 0.065,
              //       width: context.width * 0.38,
              //       child: DropdownButtonFormField<String>(
              //         dropdownColor: PrimaryColors.whiteColor,
              //         focusColor: PrimaryColors.whiteColor,
              //         icon: Icon(
              //           Icons.expand_more,
              //           color: PrimaryColors.paymentFeeColor,
              //         ),
              //         hint: Text(
              //           'Select day',
              //           style:
              //               Theme.of(context).textTheme.titleMedium?.copyWith(
              //                     fontSize: 14,
              //                     color: PrimaryColors.recurringDropdownText,
              //                   ),
              //         ),
              //         decoration: InputDecoration(
              //           filled: true,
              //           fillColor: PrimaryColors.whiteColor,
              //           enabledBorder: OutlineInputBorder(
              //             borderRadius: AppBorderRadius.BORDER_RADIUS_8,
              //             borderSide: BorderSide(
              //               color: PrimaryColors.lightGray,
              //             ),
              //           ),
              //           focusedBorder: OutlineInputBorder(
              //             borderRadius: AppBorderRadius.BORDER_RADIUS_8,
              //             borderSide: BorderSide(
              //               color: PrimaryColors.lightGray,
              //             ),
              //           ),
              //           hintStyle:
              //               Theme.of(context).textTheme.bodySmall?.copyWith(
              //                     color: PrimaryColors.darkBlack,
              //                   ),
              //           border: OutlineInputBorder(),
              //           contentPadding:
              //               EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              //         ),
              //         value: currentState.weekdays,
              //         items: cubit.weekDays.map((item) {
              //           return DropdownMenuItem<String>(
              //             value: item,
              //             child: Text(
              //               item,
              //               style: Theme.of(context)
              //                   .textTheme
              //                   .titleMedium
              //                   ?.copyWith(
              //                     fontSize: 14,
              //                     color: PrimaryColors.recurringDropdownText,
              //                   ),
              //             ),
              //           );
              //         }).toList(),
              //         onChanged: (newValue) {
              //           if (newValue != null) {
              //             cubit.setWeekDays(newValue);
              //           }
              //         },
              //       ),
              //     ),
              //   ],
              // ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Every',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12,
                          color: PrimaryColors.recurringDropdownText,
                        ),
                  ),
                  const Gap(5),
                  SizedBox(
                    height: context.height * 0.065,
                    width: context.width * 0.38,
                    child: GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          backgroundColor: PrimaryColors.lightGray,
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(16)),
                          ),
                          builder: (context) {
                            final selected =
                                List<String>.from(currentState.weekdays ?? []);
                            return StatefulBuilder(
                              builder: (context, setState) {
                                return SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const SizedBox(height: 16),
                                      Text('Select Days',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color:
                                                      PrimaryColors.fullBlack)),
                                      Divider(color: PrimaryColors.fullBlack),
                                      ...cubit.weekDays.map((day) {
                                        final isChecked =
                                            selected.contains(day);
                                        return CheckboxListTile(
                                          title: Text(
                                            day,
                                            style: TextStyle(
                                                color: PrimaryColors.fullBlack),
                                          ),
                                          value: isChecked,
                                          onChanged: (val) {
                                            setState(() {
                                              if (val == true) {
                                                selected.add(day);
                                              } else {
                                                selected.remove(day);
                                              }
                                            });
                                          },
                                        );
                                      }),
                                      Gap(10),
                                      OrderStatusButton(
                                        height: context.height * 0.051,
                                        text: "Send",
                                        buttonColor:
                                            PrimaryColors.darkGreenColor,
                                        onTap: () {
                                          cubit.setWeekDays(selected);
                                          Navigator.pop(context);
                                        },
                                      ),
                                      const SizedBox(height: 16),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          color: PrimaryColors.whiteColor,
                          borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                          border: Border.all(color: PrimaryColors.lightGray),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                currentState.weekdays?.isNotEmpty == true
                                    ? currentState.weekdays!.join(', ')
                                    : 'Select day',
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontSize: 14,
                                      color:
                                          PrimaryColors.recurringDropdownText,
                                    ),
                              ),
                            ),
                            Icon(
                              Icons.expand_more,
                              color: PrimaryColors.paymentFeeColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Gap(10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Until',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: PrimaryColors.recurringDropdownText,
                    ),
              ),
              const Gap(5),
              GestureDetector(
                onTap: () {
                  context.read<RecurringBookingCubit>().scrollToTop();
                },
                child: Container(
                  height: context.height * 0.065,
                  width: context.width * 0.38,
                  decoration: BoxDecoration(
                    color: PrimaryColors.whiteColor,
                    borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                    border: Border.all(
                      color: PrimaryColors.lightGray,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            DateFormat('MMMM d, yyyy')
                                .format(state.selectedDayFromCalendar),
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontSize: 14,
                                  color: PrimaryColors.recurringDropdownText,
                                ),
                          ),
                          const Gap(5),
                          Icon(
                            Icons.calendar_today,
                            color: PrimaryColors.recurringDropdownText,
                            size: 15,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Gap(10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Summary',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      color: PrimaryColors.recurringDropdownText,
                    ),
              ),
              const Gap(5),
              ProfileSetupTextfield(
                backgroundColor: PrimaryColors.whiteColor,
                controller: summaryController!,
                hintText: "Write your summary...",
                hintStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 14,
                      color: PrimaryColors.lightGray,
                    ),
                maxLines: 3,
                minLines: 3,
              ),
            ],
          )
        ],
      ).padding(
        EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
      ),
    );
  }
}
