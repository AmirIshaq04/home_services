import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/widgets/calendar_screen_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class RecurringBooking extends StatelessWidget {
  const RecurringBooking({super.key});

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
        text: "Recurring Booking",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body:Column()
      //  CalendarScreenWidget(
      //   isRecurring: true,
      //   onTap: () {
      //    // navigationService.to(name: Routes.BOOKINGPAYMENTSCREEN);
      //   },
      // ),
    );
  }
}
