import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/calendar/calendar_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/calendar/calendar_cubit_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/payment_summary.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatelessWidget {
  CalendarScreen({super.key});
  final List<String> timeSlots = [
    "08:00 AM",
    "09:00 AM",
    "10:00 AM",
    "11:00 AM",
    "12:00 PM",
    "01:00 PM",
    "02:00 PM",
    "03:00 PM",
    "04:00 PM",
    "05:00 PM"
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      appBar: CustomAppBar(
        leadingIcon: Icons.chevron_left,
        onTap: () {},
        leadingIconColor: Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: Color(0xffB8B8B8),
            ),
        text: "Calendar Booking",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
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
                  onSendRequest: () {
                    navigationService.to(name: Routes.SENDREQUESTSCREEN);
                  }),
            )
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return BlocBuilder<CalendarCubit, CalendarCubitState>(
      builder: (context, state) {
        final cubit = context.read<CalendarCubit>();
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
            const Gap(10),
            Container(
              decoration: BoxDecoration(
                borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                border: Border.all(
                  color: PrimaryColors.lightGray,
                ),
              ),
              child: TableCalendar(
                firstDay: DateTime.utc(2010, 10, 16),
                lastDay: DateTime.utc(2030, 3, 14),
                focusedDay: state.focusDay,
                selectedDayPredicate: (day) =>
                    isSameDay(state.selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  cubit.selectDay(selectedDay, focusedDay);
                },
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
                    color: Colors.teal.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  selectedTextStyle: TextStyle(color: PrimaryColors.whiteColor),
                  selectedDecoration: BoxDecoration(
                    color: PrimaryColors.darkGreenColor,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(8),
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
                  final isSelected = state.selectedTime == time;
                  return GestureDetector(
                    onTap: () {
                      context.read<CalendarCubit>().selectTime(time);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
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
          ],
        ).padding(
          EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
        );
      },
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
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          ),
          child: TextField(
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
}
