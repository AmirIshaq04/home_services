import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/customer/data/models/add_review_service_model.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/add_review_service_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/add_review_service_state.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/widgets/see_all_reviews_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/common/theme/primary_colors.dart';

class SeeAllReviewsScreen extends StatelessWidget {
  SeeAllReviewsScreen({super.key});
  final TextEditingController reviewController = TextEditingController();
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
        text: "Reviews",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: ClipRRect(
              borderRadius: AppBorderRadius.BORDER_RADIUS_12,
              child: Container(
                decoration: BoxDecoration(
                  color: PrimaryColors.whiteColor,
                  borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                  border: Border.all(
                    color: PrimaryColors.lightGray,
                  ),
                ),
                child: ListView.builder(
                  padding: EdgeInsets.only(
                    bottom: 15.0,
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: SeeAllReviewsWidget(
                            profileTitle: "Ronnie Jason",
                            providerName: "Beaverise User",
                            postedTime: "1 month ago",
                            ratingCount: "4.5",
                            review:
                                "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris sit amet turpis nec ante consequat consectetur. Praesent varius consequat metus ut vehicula. Sed dignissim fringilla ligula, auctor imperdiet risus tristique id.",
                          ),
                        ),
                        const Gap(20),
                        Divider(
                          thickness: 2,
                          color: PrimaryColors.descriptionDivider,
                        ).padding(
                          EdgeInsets.only(left: 20.0, right: 20.0),
                        ),
                        const Gap(20),
                      ],
                    ).padding(
                      const EdgeInsets.symmetric(horizontal: 10.0),
                    );
                  },
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 15,
            right: 15,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: OrderStatusButton(
                onTap: () {
                  showReviewsDialogue(context);
                },
                height: context.height * 0.061,
                isReviewButton: true,
                text: "Write Review",
                textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 14,
                      color: PrimaryColors.darkGreenColor,
                    ),
                buttonColor: PrimaryColors.whiteColor,
                borderColor: PrimaryColors.lightGray,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showReviewsDialogue(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return BlocConsumer<AddReviewServiceCubit, AddReviewServiceState>(
          listener: (context, state) {
            if (state is AddReviewServicFailure) {
              toast(state.error);
            } else if (state is AddReviewServiceSuccess) {
              reviewController.clear();
              toast("Thanks for the review");
              Navigator.pop(context);
            }
          },
          builder: (context, state) {
            if (state is AddReviewServicLoading) {
              return Center(
                child: CupertinoActivityIndicator(radius: 15),
              );
            }

            return AlertDialog(
              backgroundColor: PrimaryColors.lightGray,
              title: Text(
                "Write Review",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: PrimaryColors.darkBlack,
                    ),
              ),
              content: TextField(
                controller: reviewController,
                cursorColor: PrimaryColors.lightGray,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: PrimaryColors.fullBlack,
                    ),
                maxLines: 4,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: PrimaryColors.lightGray,
                  hintText: "Enter your review here...",
                  hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: PrimaryColors.lightBlack,
                      ),
                  border: OutlineInputBorder(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                    borderSide: BorderSide(color: PrimaryColors.lightBlack),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                    borderSide: BorderSide(color: PrimaryColors.lightBlack),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                    borderSide: BorderSide(color: PrimaryColors.lightBlack),
                  ),
                ),
              ),
              actions: [
                Row(
                  children: [
                    Expanded(
                      child: OrderStatusButton(
                        onTap: () {
                          Navigator.pop(context);
                          reviewController.clear();
                        },
                        text: "Cancel",
                        buttonColor: PrimaryColors.darkGreenColor,
                      ),
                    ),
                    Expanded(
                      child: OrderStatusButton(
                        onTap: () {
                          final userId = "685906031d26d5bd7157c346";
                          final serviceId = "684fc57e18570a5c20a31e4c";
                          final review = reviewController.text.trim();
                          context
                              .read<AddReviewServiceCubit>()
                              .addServiceReview(
                                userId: userId,
                                serviceId: serviceId,
                                review: review,
                              );
                        },
                        text: "Send",
                        buttonColor: PrimaryColors.darkGreenColor,
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }
}
