import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/add_review_service_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/add_review_service_state.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/get_reviews_service_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/get_reviews_service_state.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/widgets/see_all_reviews_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../../../../../core/common/theme/primary_colors.dart';

class SeeAllReviewsScreen extends StatefulWidget {
  const SeeAllReviewsScreen({super.key});

  @override
  State<SeeAllReviewsScreen> createState() => _SeeAllReviewsScreenState();
}

class _SeeAllReviewsScreenState extends State<SeeAllReviewsScreen> {
  final TextEditingController reviewController = TextEditingController();
  @override
  void initState() {
    context.read<GetReviewsServiceCubit>().getServiceReview(
          serviceId: "/684fc57e18570a5c20a31e4e",
          showLoader: true,
        );
    super.initState();
  }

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
      body: BlocConsumer<GetReviewsServiceCubit, GetReviewsServiceState>(
        listener: (context, state) {
          if (state is GetReviewServicFailure) {
            toast(state.error);
            print(state.error);
          }
        },
        builder: (context, state) {
          if (state is GetReviewServicLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is GetReviewServicFailure) {
            toast(state.error);
          }
          if (state is GetReviewServiceSuccess) {
            final reviews = state.reviews;
            final baseUrl =
                'https://3f47-2407-d000-f-607b-1c44-6546-767a-1f33.ngrok-free.app/uploads/';
            return Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: ClipRRect(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                    child: Container(
                      decoration: BoxDecoration(
                        color: PrimaryColors.whiteColor,
                        borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                        border: Border.all(color: PrimaryColors.lightGray),
                      ),
                      child: ListView.builder(
                        padding: const EdgeInsets.only(bottom: 15.0),
                        itemCount: reviews.length,
                        itemBuilder: (context, index) {
                          final review = reviews[index];
                          print("ppp${review.photo}");
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10.0),
                                child: SeeAllReviewsWidget(
                                  image: review.photo ?? '',
                                  profileTitle: "Ronnie Jason",
                                  providerName: "Beaverise User",
                                  postedTime: review.createdAt.timeAgo(),
                                  ratingCount: review.rating??1,
                                  review: review.review??"",
                                  initialRating: review.rating??1,
                                  maxRating: 5,
                                ),
                              ),
                              const Gap(20),
                              Divider(
                                thickness: 2,
                                color: PrimaryColors.descriptionDivider,
                              ).padding(
                                  const EdgeInsets.symmetric(horizontal: 20)),
                              const Gap(20),
                            ],
                          ).padding(const EdgeInsets.symmetric(horizontal: 10));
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
                      onTap: () => showReviewsDialogue(context),
                      height: context.height * 0.061,
                      isReviewButton: true,
                      text: "Write Review",
                      textStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                                color: PrimaryColors.darkGreenColor,
                              ),
                      buttonColor: PrimaryColors.whiteColor,
                      borderColor: PrimaryColors.lightGray,
                    ),
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink(); // Default fallback
        },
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
              context.read<GetReviewsServiceCubit>().getServiceReview(
                    serviceId: "684fc57e18570a5c20a31e4c",
                  );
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
                      fontSize: 15,
                    ),
                maxLines: 4,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: PrimaryColors.lightGray,
                  hintText: "Enter your review here...",
                  hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: PrimaryColors.lightBlack,
                        fontSize: 15,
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
                          context
                              .read<GetReviewsServiceCubit>()
                              .getServiceReview(
                                serviceId: "684fc57e18570a5c20a31e4c",
                                showLoader: false,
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
