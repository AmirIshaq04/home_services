import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/service_details_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ServicesDetailsScreen extends StatelessWidget {
  const ServicesDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: CustomAppBar(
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
        text: "Service Details",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ServiceDetailsWidget(
              ratingCount: "4.5",
              reviewsCount: "(201)",
              categoryName: "Professional Home Cleaner",
              serviceName: "Cleaning",
              availability: "Available",
              description:
                  "Lorem Ispem.................................................",
              postedTime: "Momemt ago",
              onTap: () {
                navigationService.to(name: Routes.SEEALLREVIEWS);
              },
              price: "\$8",
              skills: ["Cleaning"],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: context.height * 0.1,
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
        child:
            BlocBuilder<HomeCubit, HomeCubitState>(builder: (context, state) {
          return BottomAppBar(
            color: PrimaryColors.whiteColor,
            child: Row(
              children: [
                Expanded(
                  child: OrderStatusButton(
                    onTap: () {
                      context
                          .read<HomeCubit>()
                          .chooseOption(SelectOption.messsage);
                    },
                    borderColor: PrimaryColors.lightGray,
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 16,
                          color: state.selectedType == SelectOption.messsage
                              ? PrimaryColors.whiteColor
                              : PrimaryColors.darkPurple,
                        ),
                    height: context.height * 0.06,
                    buttonColor: state.selectedType == SelectOption.messsage
                        ? PrimaryColors.darkGreenColor
                        : PrimaryColors.whiteColor,
                    text: "Message",
                  ),
                ),
                Gap(10),
                Expanded(
                  child: OrderStatusButton(
                    onTap: () {
                      context
                          .read<HomeCubit>()
                          .chooseOption(SelectOption.bookNow);
                      showBookingSystemSheet(context);
                    },
                    borderColor: PrimaryColors.lightGray,
                    height: context.height * 0.06,
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 16,
                          color: state.selectedType == SelectOption.bookNow
                              ? PrimaryColors.whiteColor
                              : PrimaryColors.darkPurple,
                        ),
                    buttonColor: state.selectedType == SelectOption.bookNow
                        ? PrimaryColors.darkGreenColor
                        : PrimaryColors.whiteColor,
                    text: "Book Now",
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  void showBookingSystemSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: PrimaryColors.whiteColor,
      context: context,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16),
        topRight: Radius.circular(16),
      )),
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text('Booking System',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 22,
                            color: PrimaryColors.fullBlack,
                          )),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.close,
                      color: PrimaryColors.fullBlack,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(),
              _bookingOption(
                onTap: () {
                  navigationService.to(name: Routes.INSTANTBOOKINGSCREEN);
                },
                context: context,
                image: Assets.images.userProfile.flash.path,
                text: 'Instant Booking',
              ),
              _bookingOption(
                onTap: () {
                  navigationService.to(name: Routes.RECURRINGBOOKING);
                },
                context: context,
                image: Assets.images.userProfile.arrowReset.path,
                text: 'Recurring Booking',
              ),
              _bookingOption(
                onTap: () {
                  navigationService.to(name: Routes.CALENDARSCREEN);
                },
                context: context,
                image: Assets.images.userProfile.calendar.path,
                text: 'Calendar Booking',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _bookingOption(
      {required BuildContext context,
      required String text,
      required VoidCallback onTap,
      required String image}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      leading: ImageView(
        image,
        height: context.height * 0.03,
      ),
      title: Text(
        text,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 20,
              color: PrimaryColors.fullBlack,
            ),
      ),
    );
  }
}
