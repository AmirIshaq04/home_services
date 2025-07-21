import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/message/chat_lists_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/message/message_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/message/widgets/chat_list.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/message/widgets/message_list.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/professional_navbar.dart/professional_navbar_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/professional_navbar.dart/professional_navbar_state.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/bids/bid_screen.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/home/professional_home_screen.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_booking/professional_booking.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/professional_profile.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ProfessionalNavbar extends StatelessWidget {
  ProfessionalNavbar({super.key});

  final List<Widget> professionaScreens = [
    ProfessionalHomeScreen(),
    ProfessionalBooking(),
    ChatListsScreen(),
    BidScreen(),
    ProfessionalProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfessionalNavbarCubit, ProfessionalNavbarState>(
      builder: (context, state) {
        return Scaffold(
          body: professionaScreens[state.selectedIndex],
          backgroundColor: PrimaryColors.whiteColor,
          floatingActionButton: FloatingActionButton(
            backgroundColor: PrimaryColors.darkGreenColor,
            shape: CircleBorder(),
            child: ImageView(Assets.images.userProfile.briefcase),
            onPressed: () {
              context.read<ProfessionalNavbarCubit>().selectIndex(3);
            },
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: BottomAppBar(
            height: context.height * 0.09,
            shadowColor: PrimaryColors.lightGray,
            color: PrimaryColors.whiteColor,
            // bottomNavigationBar: BottomAppBar(
            //   height: context.height * 0.09,
            //   shadowColor: PrimaryColors.lightGray,
            //   color: PrimaryColors.whiteColor,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildNavBarItmes(
                    index: 0,
                    selectedIndex: state.selectedIndex,
                    context: context,
                    image: Assets.images.userProfile.home,
                    text: "Home"),
                _buildNavBarItmes(
                    index: 1,
                    selectedIndex: state.selectedIndex,
                    context: context,
                    image: Assets.images.userProfile.bookingIcon,
                    text: "Bookings"),
                const Gap(6),
                _buildNavBarItmes(
                    index: 2,
                    selectedIndex: state.selectedIndex,
                    context: context,
                    image: Assets.images.userProfile.messageNavIcon,
                    text: "Messages"),
                // _buildNavBarItmes(
                //     index: 3,
                //     selectedIndex: state.selectedIndex,
                //     context: context,
                //     image: Assets.images.userProfile.briefcase,
                //     text: "Bid"),
                _buildNavBarItmes(
                    index: 4,
                    selectedIndex: state.selectedIndex,
                    context: context,
                    image: Assets.images.userProfile.profileNavIcon,
                    text: "Profile"),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavBarItmes(
      {required BuildContext context,
      required String text,
      required int index,
      required int selectedIndex,
      required String image}) {
    final isSelected = index == selectedIndex;
    return GestureDetector(
      onTap: () {
        context.read<ProfessionalNavbarCubit>().selectIndex(index);
      },
      child: Column(
        children: [
          ImageView(
            image,
            color: isSelected
                ? PrimaryColors.darkGreenColor
                : PrimaryColors.navBarTextColor,
          ),
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 14,
                  color: isSelected
                      ? PrimaryColors.darkGreenColor
                      : PrimaryColors.navBarTextColor,
                ),
          ),
        ],
      ),
    );
  }
}
