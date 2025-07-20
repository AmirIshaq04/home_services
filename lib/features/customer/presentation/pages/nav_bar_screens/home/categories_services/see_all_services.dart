import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/widgets/all_services_card_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/widgets/filter_bottom_sheet_content_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/search_widget.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SeeAllServices extends StatelessWidget {
  SeeAllServices({super.key});
  final TextEditingController serachController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: _body(context),
      )),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(20),
        SearchWidget(
          icon: Icons.chevron_left,
          readOnly: false,
          controller: serachController,
          onTap: () {},
          postfixIcon: CupertinoIcons.xmark,
          postfixOnTap: () {
            serachController.clear();
            serachController.selection =
                const TextSelection.collapsed(offset: 0);
          },
          hintText: 'Search...',
        ),
        const Gap(15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  "Pet care",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 20,
                        color: PrimaryColors.darkBlack,
                      ),
                ),
              ],
            ),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    sortingBottomsheet(context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 7, vertical: 6),
                    decoration: BoxDecoration(
                      color: PrimaryColors.whiteColor,
                      borderRadius: AppBorderRadius.BORDER_RADIUS_19,
                      border: Border.all(color: PrimaryColors.lightGray),
                    ),
                    child: Row(
                      children: [
                        Text(
                          "Sort",
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 13,
                                    color: PrimaryColors.darkBlack,
                                  ),
                        ),
                        const Gap(5),
                        ImageView(
                          Assets.images.userProfile.sort,
                          height: context.height * 0.02,
                        ),
                      ],
                    ),
                  ),
                ),
                const Gap(15),
                GestureDetector(
                  onTap: () {
                    filterBottomsheet(context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 7, vertical: 6),
                    decoration: BoxDecoration(
                      color: PrimaryColors.whiteColor,
                      borderRadius: AppBorderRadius.BORDER_RADIUS_19,
                      border: Border.all(color: PrimaryColors.lightGray),
                    ),
                    child: Row(
                      children: [
                        Text(
                          "Filters",
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 14,
                                    color: PrimaryColors.darkBlack,
                                  ),
                        ),
                        const Gap(5),
                        ImageView(
                          Assets.images.userProfile.fillter,
                          height: context.height * 0.02,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const Gap(25),
        Expanded(
          child: GridView.builder(
            itemCount: 8,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 20,
              crossAxisSpacing: 10,
              mainAxisExtent: context.height * 0.33,
            ),
            itemBuilder: (context, index) {
              return AllServicesCardWidget(
                  image: Assets.images.professional.image1.path,
                  providerName: "Andy Omena",
                  serviceName: "Painting",
                  price: "\$98",
                  rating: "4.5",
                  totalrating: "(20)");
            },
          ),
        )
      ],
    );
  }

  void sortingBottomsheet(BuildContext context) {
    showModalBottomSheet(
      showDragHandle: true,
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
              ListTile(
                leading: Icon(
                  CupertinoIcons.money_dollar,
                  color: PrimaryColors.lightGray,
                ),
                title: Text(
                  "Price Low to High",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 15,
                        color: PrimaryColors.darkBlack,
                      ),
                ),
              ),
              Divider(color: PrimaryColors.lightGray).padding(
                EdgeInsets.symmetric(horizontal: 10.0),
              ),
              const Gap(5),
              ListTile(
                leading: Icon(
                  CupertinoIcons.money_dollar,
                  color: PrimaryColors.lightGray,
                ),
                title: Text(
                  "Price High to Low",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 15,
                        color: PrimaryColors.darkBlack,
                      ),
                ),
              ),
              Divider(color: PrimaryColors.lightGray).padding(
                EdgeInsets.symmetric(horizontal: 10.0),
              ),
              const Gap(5),
              ListTile(
                leading: Icon(
                  CupertinoIcons.star,
                  size: 15,
                  color: PrimaryColors.lightGray,
                ),
                title: Text(
                  "Most Booked",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 15,
                        color: PrimaryColors.darkBlack,
                      ),
                ),
              ),
              Divider(color: PrimaryColors.lightGray).padding(
                EdgeInsets.symmetric(horizontal: 10.0),
              ),
              const Gap(5),
              ListTile(
                leading: Icon(
                  Icons.fiber_new,
                  color: PrimaryColors.lightGray,
                ),
                title: Text(
                  "Newest",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 15,
                        color: PrimaryColors.darkBlack,
                      ),
                ),
              ),
              const Gap(50),
              Row(
                children: [
                  Expanded(
                    child: OrderStatusButton(
                        outerPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        height: context.height * 0.050,
                        text: "Cancel",
                        buttonColor: PrimaryColors.darkGreenColor),
                  ),
                  Expanded(
                    child: OrderStatusButton(
                        outerPadding: EdgeInsets.symmetric(horizontal: 10.0),
                        height: context.height * 0.050,
                        text: "Apply",
                        buttonColor: PrimaryColors.darkGreenColor),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  void filterBottomsheet(BuildContext context) {
    showModalBottomSheet(
      showDragHandle: true,
      backgroundColor: PrimaryColors.whiteColor,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      isScrollControlled: true,
      builder: (_) {
        return FilterBottomSheetContentWidget();
      },
    );
  }
}
