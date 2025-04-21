import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit_state.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/quote_received_nav_bar/completion_request_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/quote_received_nav_bar/quote_received_screen.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuoteReceivedNavBar extends StatelessWidget {
  QuoteReceivedNavBar({super.key});

  final List<Widget> customerScreens = [
    CompletionRequestScreen(),
    QuoteReceivedScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuoteNavbarCubit, QuoteNavbarCubitState>(
      builder: (context, state) {
        return Scaffold(
          body: customerScreens[state.selectedIndex],
          backgroundColor: PrimaryColors.whiteColor,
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
                    image: Assets.images.quoteCustomer.completed.path,
                    text: "Completion Requests"),
                Padding(
                  padding: const EdgeInsets.only(right: 13.0),
                  child: _buildNavBarItmes(
                      index: 1,
                      selectedIndex: state.selectedIndex,
                      context: context,
                      image: Assets.images.quoteCustomer.vector.path,
                      text: "Quotes Received"),
                ),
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
        context.read<QuoteNavbarCubit>().selectIndex(index);
      },
      child: Column(
        children: [
          ImageView(
            image,
            height: context.height * 0.02,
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
