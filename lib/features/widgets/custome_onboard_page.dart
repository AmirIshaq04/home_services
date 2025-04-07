import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/widgets/custom_onboard_button.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomeOnboardPage extends StatelessWidget {
  final String backgroundImage;
  final String text;

  final Widget button;

  const CustomeOnboardPage({
    super.key,
    required this.backgroundImage,
    required this.button,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final textScaleFactor = MediaQuery.textScaleFactorOf(context);
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Stack(
      fit: StackFit.expand,
      children: [
        ImageView(
          backgroundImage,
          fit: BoxFit.cover,
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: 15,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ImageView(
                      Assets.images.main.beatLogo,
                      height: screenHeight * 0.04,
                    ),
                  ),
                  InkWell(
                    onTap: () =>
                        navigationService.replaceAll(name: Routes.LOGINSCREEN),
                    child: Text(
                      "Skip",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 16 * textScaleFactor,
                            color: const Color(0xffB8B8B8),
                          ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                text,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 24 * textScaleFactor,
                      color: const Color(0xff12CCB7),
                      fontWeight: FontWeight.w600,
                    ),
              ),
              SizedBox(height: screenHeight * 0.02),
              button,
              SizedBox(height: screenHeight * 0.05),
            ],
          ),
        ),
      ],
    );
    // return Stack(
    //   fit: StackFit.expand,
    //   children: [
    //     SizedBox(
    //       height: 10,
    //       width: 10,
    //       child: ImageView(
    //         backgroundImage,
    //         fit: BoxFit.cover,
    //       ),
    //     ),
    //     Column(
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       crossAxisAlignment: CrossAxisAlignment.center,
    //       children: [
    //         const Gap(15),
    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //           children: [
    //             Expanded(
    //               child: ImageView(
    //                 Assets.images.main.beatLogo,
    //                 height: 30,
    //               ),
    //             ),
    //             InkWell(
    //               onTap: () {
    //                 navigationService.replaceAll(name: Routes.LOGINSCREEN);
    //               },
    //               child: Text(
    //                 "Skip",
    //                 style: Theme.of(context).textTheme.bodySmall?.copyWith(
    //                       fontSize: 19,
    //                       color: Color(0xffB8B8B8),
    //                     ),
    //               ),
    //             )
    //           ],
    //         ),
    //         Spacer(),
    //         Text(
    //           textAlign: TextAlign.center,
    //           text,
    //           style: Theme.of(context).textTheme.bodySmall?.copyWith(
    //                 fontSize: 26,
    //                 color: Color(0xff12CCB7),
    //                 fontWeight: FontWeight.w600,
    //               ),
    //         ),
    //         const Gap(30),
    //         button,
    //       ],
    //     ).padding(
    //       EdgeInsets.only(left: 10, right: 20.0, bottom: 35),
    //     )
    //   ],
    // );
  }
}
