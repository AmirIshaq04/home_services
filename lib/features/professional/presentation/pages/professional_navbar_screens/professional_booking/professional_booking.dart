import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/widgets/custom_booking_card.dart';
import 'package:beatask_flutter/features/widgets/home_profile_header.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfessionalBooking extends StatelessWidget {
  const ProfessionalBooking({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(20),
                HomeProfileHeader(
                  icon: Icons.settings,
                ),
                const Gap(10),
                Divider(
                  color: PrimaryColors.lightGray,
                ),
                _body(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0, right: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(20),
          Text(
            "Upcoming Bookings",
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontSize: 18, color: PrimaryColors.darkBlack),
          ),
          const Gap(15),
          ListView.builder(
            itemCount: 5,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: CustomBookingCard(),
              );
            },
          ),
        ],
      ),
    );
  }
}
