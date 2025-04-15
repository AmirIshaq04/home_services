import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit_state.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/description_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/rating_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/reviews_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ProviderInfo extends StatelessWidget {
  const ProviderInfo({super.key});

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
        text: "Provider Info",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: _body(context),
      bottomNavigationBar: Container(
        height: context.height * 0.10,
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
        child: BottomAppBar(
          color: PrimaryColors.whiteColor,
          child: OrderStatusButton(
            height: context.height * 0.040,
            outerPadding: EdgeInsets.zero,
            buttonColor: PrimaryColors.darkGreenColor.withOpacity(0.1),
            text: "Message",
            borderRadius: AppBorderRadius.BORDER_RADIUS_27,
            textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 18,
                  color: PrimaryColors.darkGreenColor,
                ),
            borderColor: PrimaryColors.darkGreenColor,
            padding: EdgeInsets.symmetric(horizontal: 11.0, vertical: 0),
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ImageView(
            Assets.images.userProfile.andyOsmena.path,
          ),
          const Gap(15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        "Andy Omena",
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 20,
                                  color: PrimaryColors.selectPaymentTextColor,
                                ),
                      ),
                      const Gap(5),
                      Icon(
                        Icons.star,
                        size: 18,
                        color: PrimaryColors.starColor,
                      ),
                      const Gap(5),
                      Text(
                        "4.6",
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 12,
                                  color: PrimaryColors.descriptionTextColor,
                                ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      OrderStatusButton(
                        outerPadding: EdgeInsets.zero,
                        buttonColor:
                            PrimaryColors.darkGreenColor.withOpacity(0.2),
                        text: "Available ",
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontSize: 12,
                                  color: PrimaryColors.selectPaymentTextColor,
                                ),
                        borderColor: PrimaryColors.darkGreenColor,
                        height: context.height * 0.048,
                        padding:
                            EdgeInsets.symmetric(horizontal: 11.0, vertical: 0),
                      ),
                      const Gap(10),
                      Container(
                        padding: EdgeInsets.all(5.0),
                        decoration: BoxDecoration(
                            color: PrimaryColors.whiteColor,
                            shape: BoxShape.circle),
                        child: Icon(
                          Icons.favorite_outline,
                          size: 16,
                          color: PrimaryColors.favoriteColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Gap(15),
              Text(
                "Reliable Home Service Provider",
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 15,
                      color: PrimaryColors.descriptionTextColor,
                    ),
              ),
              const Gap(20),
              BlocBuilder<HomeCubit, HomeCubitState>(builder: (context, state) {
                return Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: PrimaryColors.whiteColor,
                        borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: OrderStatusButton(
                              onTap: () {
                                context
                                    .read<HomeCubit>()
                                    .selectButton(SelectedButton.about);
                              },
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    color: state.type == SelectedButton.about
                                        ? PrimaryColors.whiteColor
                                        : PrimaryColors.rattingColor,
                                  ),
                              height: context.height * 0.050,
                              buttonColor: state.type == SelectedButton.about
                                  ? PrimaryColors.darkGreenColor
                                  : PrimaryColors.whiteColor,
                              text: "About",
                            ),
                          ),
                          Expanded(
                            child: OrderStatusButton(
                              onTap: () {
                                context
                                    .read<HomeCubit>()
                                    .selectButton(SelectedButton.reviews);
                              },
                              height: context.height * 0.050,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    color: state.type == SelectedButton.reviews
                                        ? PrimaryColors.whiteColor
                                        : PrimaryColors.rattingColor,
                                  ),
                              buttonColor: state.type == SelectedButton.reviews
                                  ? PrimaryColors.darkGreenColor
                                  : PrimaryColors.whiteColor,
                              text: "Reviews",
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(15),
                    if (state.type == SelectedButton.about)
                      DescriptionWidget(
                        descriptionText:
                            "Le Lorem Ipsum est simplement du faux texte les tse employé dans la composion et les es mise en page avant impression. Le Lorem Ipsum tues est lete faux texte standard de l’imprimerie depuis.Lorem ipsum dolor sit amet, consectetur adipiscing elit. Etiam viverra turpis a mi interdum estedictum at ut est. Etiam pulvinar, esorci et dignissim ultrices, mauris felis varius ipsum, at convallis felis estturpis lorem id nunc. Nulla tempus sodales arcu, sodales este geste enim tempor ai. Nam viverra esturna eu metus venenatis pellentesque. Aliquam bibendum, risus ac varius accumsan, nisi leo tincidunt leo, dessit amet consequat odio eros ut nisi. Suspendisse porta est justo at convallis tempus.",
                        skillsTextOne: "Plumber",
                        skillsTextTwo: "Cleaning",
                        skillsTextThree: "Fixing",
                      )
                    else if (state.type == SelectedButton.reviews)
                      _reviewsWidget(context),
                  ],
                );
              }),
            ],
          ).padding(
            EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
          ),
        ],
      ),
    );
  }

  Widget _reviewsWidget(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: PrimaryColors.lightGray),
        borderRadius: AppBorderRadius.BORDER_RADIUS_12,
      ),
      child: Column(
        children: [
          RatingWidget(),
          ReviewsWidget(),
          ReviewsWidget(),
          ReviewsWidget(),
          const Gap(35),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                border: Border.all(
                  color: PrimaryColors.lightGray,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "See All Reviews",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14,
                          color: PrimaryColors.lightBlack,
                        ),
                  ),
                  const Gap(5),
                  ImageView(
                    Assets.images.userProfile.open,
                    color: PrimaryColors.favoriteColor,
                    height: context.height * 0.02,
                  ),
                ],
              ).padding(
                EdgeInsets.symmetric(horizontal: 0, vertical: 5.0),
              ),
            ),
          )
        ],
      ).padding(
        EdgeInsets.symmetric(horizontal: 0.0, vertical: 15.0),
      ),
    );
  }
}
