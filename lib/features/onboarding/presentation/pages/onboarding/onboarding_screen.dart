import 'dart:async';
import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/widgets/account_type_widget.dart';
import 'package:beatask_flutter/features/onboarding/presentation/widgets/transition_page.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _activeIndex = 0;

  final List<String> onboardingImages = [
    Assets.images.main.oneOnboard.path,
    Assets.images.main.twoOnb.path,
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: PrimaryColors.whiteColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                body(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(10),
        Text(
          "Welcome to Beatask",
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontSize: 15, color: PrimaryColors.lightBlack),
        ),
        const Gap(3),
        Text(
          "Book trusted Professionals",
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontSize: 20, color: PrimaryColors.darkPurple),
        ),
        const Gap(30),
        Center(
          child: SizedBox(
            height: context.height * 0.48,
            child: TransitionPage(
              images: onboardingImages,
              onPageChanged: (index) {
                setState(() {
                  _activeIndex = index;
                });
              },
            ),
          ),
        ),
        const Gap(10),
        Center(
          child: SmoothPageIndicator(
            controller: PageController(initialPage: _activeIndex),
            count: onboardingImages.length,
            effect: ColorTransitionEffect(
              dotHeight: 8,
              dotWidth: 8,
              spacing: 6,
              dotColor: PrimaryColors.ratingBarColor,
              activeDotColor: PrimaryColors.darkGreenColor,
            ),
          ),
        ),
        const Gap(20),
        Text(
          "Select account type",
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontSize: 20, color: PrimaryColors.darkBlack),
        ),
        const Gap(15),
        BlocBuilder<AccountTypeCubit, AccountTypeState>(
            builder: (context, state) {
          return Column(
            children: [
              AccountTypeWidget(
                onSelected: () {
                  navigationService.to(name: Routes.REGISTER);
                  //  navigationService.to(name: Routes.CUSTOMERDETAILSSCREEN);
                },
                imageColor: state.selected == SelectedAccountType.customer
                    ? PrimaryColors.whiteColor
                    : PrimaryColors.darkGreenColor,
                selected: state.selected == SelectedAccountType.customer,
                type: SelectedAccountType.customer,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: state.selected == SelectedAccountType.customer
                        ? Colors.transparent
                        : PrimaryColors.lightGray,
                  ),
                  borderRadius: AppBorderRadius.BORDER_RADIUS_26,
                  color: state.selected == SelectedAccountType.customer
                      ? PrimaryColors.darkGreenColor
                      : PrimaryColors.whiteColor,
                ),
                image: Assets.images.main.whiteBriefcase.path,
                text: "Customer",
              ),
              const Gap(15),
              AccountTypeWidget(
                onSelected: () {
                  navigationService.to(name: Routes.REGISTER);
                  //navigationService.to(name: Routes.CUSTOMERDETAILSSCREEN);
                },
                imageColor: state.selected == SelectedAccountType.professional
                    ? PrimaryColors.whiteColor
                    : PrimaryColors.darkGreenColor,
                selected: state.selected == SelectedAccountType.professional,
                type: SelectedAccountType.professional,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: state.selected == SelectedAccountType.professional
                        ? Colors.transparent
                        : PrimaryColors.lightGray,
                  ),
                  color: state.selected == SelectedAccountType.professional
                      ? PrimaryColors.darkGreenColor
                      : PrimaryColors.whiteColor,
                  borderRadius: AppBorderRadius.BORDER_RADIUS_26,
                ),
                image: Assets.images.userProfile.professionalHand,
                text: "Service provider",
              ),
              const Gap(15),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20.0),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Already have an account? ",
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 14,
                                    color: Color(0xff1E1E1E),
                                  ),
                        ),
                        TextSpan(
                          text: "Login",
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 14,
                                    color: Color(0xff12CCB7),
                                  ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              navigationService.to(name: Routes.LOGINSCREEN);
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        })
      ],
    ).padding(
      EdgeInsets.symmetric(horizontal: 21.0, vertical: 10.0),
    );
  }
}
