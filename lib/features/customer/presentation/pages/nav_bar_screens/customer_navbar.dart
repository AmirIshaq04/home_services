import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/nav_bar_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/nav_bar_cubit_state.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/booking/booking_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/categories_services/home_screen_customer.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/message/chat_lists_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/profile/customer_profile.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomerNavbar extends StatelessWidget {
  CustomerNavbar({super.key});

  final List<Widget> customerScreens = [
    HomeScreenCustomer(),
    BookingScreen(),
    ChatListsScreen(),
    CustomerProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavBarCubit, NavBarCubitState>(
        builder: (context, state) {
      return Scaffold(
          body: customerScreens[state.selectedIndex],
          floatingActionButton: FloatingActionButton(
            backgroundColor: PrimaryColors.darkGreenColor,
            shape: CircleBorder(),
            child: ImageView(Assets.images.userProfile.briefcase),
            onPressed: () {
              navigationService.to(name: Routes.CREATETASKSCREEN);
            },
          ),
          backgroundColor: PrimaryColors.whiteColor,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: BottomAppBar(
            height: context.height * 0.09,
            shadowColor: PrimaryColors.lightGray,
            color: PrimaryColors.whiteColor,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildNavBarItmes(
                    index: 0,
                    selectedIndex: state.selectedIndex,
                    context: context,
                    image: Assets.images.userProfile.home,
                    text: "Home"),
                Padding(
                  padding: const EdgeInsets.only(right: 13.0),
                  child: _buildNavBarItmes(
                      index: 1,
                      selectedIndex: state.selectedIndex,
                      context: context,
                      image: Assets.images.userProfile.bookingIcon,
                      text: "Bookings"),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 13.0),
                  child: _buildNavBarItmes(
                      index: 2,
                      selectedIndex: state.selectedIndex,
                      context: context,
                      image: Assets.images.userProfile.messageNavIcon,
                      text: "Messages"),
                ),
                _buildNavBarItmes(
                    index: 3,
                    selectedIndex: state.selectedIndex,
                    context: context,
                    image: Assets.images.userProfile.profileNavIcon,
                    text: "Profile"),
              ],
            ),
          ));
    });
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
        context.read<NavBarCubit>().selectIndex(index);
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
