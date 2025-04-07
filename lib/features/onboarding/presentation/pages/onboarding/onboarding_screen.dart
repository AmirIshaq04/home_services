import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/widgets/custom_onboard_button.dart';
import 'package:beatask_flutter/features/widgets/custome_onboard_page.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  void onNextPage() {
    if (currentIndex ==0) {
      _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.bounceInOut);
    } else if(currentIndex==1) {
      navigationService.replaceAll(name: Routes.LOGINSCREEN);
    }
  }

  @override
  Widget build(BuildContext context) {
     return SafeArea(
      child: PopScope(
        canPop: false,
        child: Scaffold(
          body: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      currentIndex = index;
                      setState(() {});
                    },
                    children: [
                      CustomeOnboardPage(
                        button: CustomOnboardButton(
                          currentIndex: 0,
                          totalPages: 2,
                          onPressed: onNextPage,
                        ),
                        backgroundImage: Assets.images.main.one.path,
                        text: "Book Trusted Professional for Home Services",
                      ),
                      CustomeOnboardPage(
                        button: CustomOnboardButton(
                          currentIndex: 1, 
                          totalPages: 2,
                          onPressed: onNextPage,
                        ),
                        backgroundImage: Assets.images.main.two.path,
                        text: "Booking Made Easy in Three Steps",
                      ),
                    ],
                  ),
                  
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: constraints.maxHeight * 0.32, 
                    child: Center(
                      child: SmoothPageIndicator(
                        controller: _pageController,
                        count: 2,
                        effect: ExpandingDotsEffect(
                          dotHeight: 7,
                          dotWidth: 10,
                          activeDotColor: Color(0xff12CCB7),
                          dotColor: Color(0xffD9D9D9),
                          expansionFactor: 2.5,
                          spacing: 6,
                        ),
                        onDotClicked: (index) {
                          _pageController.animateToPage(
                            index,
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
    // return SafeArea(
    //   child: PopScope(
    //     canPop: false,
    //     child: Scaffold(
    //       body: Stack(
    //         children: [
    //           PageView(
    //             controller: _pageController,
    //             onPageChanged: (index) {
    //               currentIndex = index;
    //               setState(() {});
    //             },
    //             children: [
    //               CustomeOnboardPage(
    //                   button: CustomOnboardButton(
    //                     currentIndex: 0,
    //                     totalPages: 2,
    //                     onPressed: onNextPage,
    //                   ),
    //                   backgroundImage: Assets.images.main.one.path,
    //                   text: "Book Trusted Professional for Home Services"),
    //               CustomeOnboardPage(
    //                   button:
    //                       CustomOnboardButton(currentIndex: 1, totalPages: 2),
    //                   backgroundImage: Assets.images.main.two.path,
    //                   text: "Booking Made Easy in Three Steps"),
    //             ],
    //           ),
    //           Positioned(
    //             left: 0,
    //             right: 0,
    //             bottom: MediaQuery.of(context).size.height * 0.32,
    //             child: Center(
    //               child: SmoothPageIndicator(
    //                 controller: _pageController,
    //                 count: 2,
    //                 effect: ExpandingDotsEffect(
    //                   dotHeight: 7,
    //                   dotWidth: 10,
    //                   activeDotColor: Color(0xff12CCB7),
    //                   dotColor: Color(0xffD9D9D9),
    //                   expansionFactor: 2.5,
    //                   spacing: 6,
    //                 ),
    //                 onDotClicked: (index) {
    //                   _pageController.animateToPage(
    //                     index,
    //                     duration: Duration(milliseconds: 300),
    //                     curve: Curves.easeInOut,
    //                   );
    //                 },
    //               ),
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }
}
