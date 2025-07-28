import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/calendar_booking/calendar_booking_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/calendar_booking/calendar_booking_state.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/widgets/calendar_screen_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/features/widgets/snack_bar_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalendarBookingScreen extends StatefulWidget {
  const CalendarBookingScreen({super.key});

  @override
  State<CalendarBookingScreen> createState() => _CalendarBookingScreenState();
}

class _CalendarBookingScreenState extends State<CalendarBookingScreen> {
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

  final TextEditingController instructionsController = TextEditingController();
  @override
  void initState() {
    final cubit = context.read<CalendarBookingCubit>();
    cubit.initializeCalendarState();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
        backgrounColor: PrimaryColors.whiteColor,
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
        text: "Calendar Booking",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: BlocBuilder<CalendarBookingCubit, CalendarBookingState>(
        builder: (context, state) {
          final cubit = context.read<CalendarBookingCubit>();
          if (state is CalendarBookingCalendarState) {
            return CalendarScreenWidget(
              instructionsController: instructionsController,
              bookingType: BookingType.calendar,
              selectedTime: state.selectedTimeFromCalendar,
              timeSlots: timeSlots,
              selectedDay: state.selectedDayFromCalendar,
              onTimeSelected: (selectedTime) {
                cubit.selectTime(selectedTime);
              },
              focusDay: state.focusDay,
              onDateSelected: (selectedDay, focusedDay) {
                final now = DateTime.now();
                final today = DateTime(now.year, now.month, now.day);
                final selected = DateTime(
                    selectedDay.year, selectedDay.month, selectedDay.day);
                if (selected.isAfter(today)) {
                  cubit.selectDayFromCalendar(selectedDay, focusedDay);
                } else {
                  SnackBarHelper.show(context,
                      "You can select only future dates in calendar booking!",
                      backgroundColor: PrimaryColors.whiteColor);
                }
              },
              onTap: () {
                final state = context.read<CalendarBookingCubit>().state;
                if (state is CalendarBookingCalendarState) {
                  final now = DateTime.now();
                  final selectedDate = state.selectedDayFromCalendar;
                  final selectedTime = state.selectedTimeFromCalendar;
                  if (!selectedDate
                      .isAfter(DateTime(now.year, now.month, now.day))) {
                    SnackBarHelper.show(
                      context,
                      "Please select a valid future date.",
                      backgroundColor: PrimaryColors.whiteColor,
                    );
                    return;
                  }
                  if (selectedTime.trim().isEmpty) {
                    SnackBarHelper.show(
                      context,
                      "Please select a time slot.",
                      backgroundColor: PrimaryColors.whiteColor,
                    );
                    return;
                  }
                  navigationService.to(
                    name: Routes.CALENDARBOOKINGPAYMENTSCREEN,
                    arguments: {
                      'selectedDate': selectedDate,
                      'selectedTime': selectedTime,
                      'instructions': instructionsController.text,
                    },
                  );
                }
              },
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}
