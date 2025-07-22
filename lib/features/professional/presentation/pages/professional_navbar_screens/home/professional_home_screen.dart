import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/widgets/custom_booking_card.dart';
import 'package:beatask_flutter/features/widgets/home_profile_header.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfessionalHomeScreen extends StatelessWidget {
  const ProfessionalHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(20),
              HomeProfileHeader(
                icon: Icons.notifications_none_outlined,
              ).padding(
                EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
              ),
              const Gap(10),
              Divider(
                color: PrimaryColors.lightGray,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _body(context),
                ],
              ),
              const Gap(30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Pending Tasks",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 18, color: PrimaryColors.darkBlack),
                  ),
                  Gap(20),
                  Image.asset(
                    "assets/images/professional/home/done.png",
                    height: context.height * 0.2,
                  ).center(),
                  // ImageView(
                  //   Assets.images.professional.home.done.path,
                  //   height: context.height * 0.2,
                  // ).center(),
                  Gap(20),
                  Text(
                    "No pending tasks Yet",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 16, color: PrimaryColors.lightBlack),
                  ).center(),
                  Gap(
                    40,
                  ),
                ],
              ).padding(
                const EdgeInsets.only(left: 30.0),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return SingleChildScrollView(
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
          SizedBox(
            height: context.height * 0.39,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: context.width * 0.82),
                    child: CustomBookingCard(),
                  ),
                );
              },
            ),
          ),
        ],
      ).padding(
        const EdgeInsets.only(left: 30.0),
      ),
    );
  }
}
