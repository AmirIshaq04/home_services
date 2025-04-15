import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/service_details_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ServicesDetailsScreen extends StatelessWidget {
  const ServicesDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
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
            ServiceDetailsWidget(),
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
}
