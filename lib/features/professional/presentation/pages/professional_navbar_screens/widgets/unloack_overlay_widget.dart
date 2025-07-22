import 'dart:ui';

import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class UnloackOverlayWidget extends StatelessWidget {
  const UnloackOverlayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Container(
          color: Color(0xffF8F8F8).withOpacity(0.1),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: ImageView(
                      Assets.images.professional.unlock.path,
                      height: context.height * 0.2,
                    ),
                  ),
                  const Gap(8),
                  Text(
                    'Unlock Performance Dashboard',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 22, color: PrimaryColors.greyBlackColor),
                  ),
                  const Gap(5),
                  Text(
                    'Detailed analytics to optimize your quoting strategy, win more jobs, and grow fast.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 14,
                        color: PrimaryColors.deactivateAccountColor),
                  ),
                  const Gap(20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'What you’ll get:',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(
                                fontSize: 16, color: PrimaryColors.fullBlack),
                      ),
                      const Gap(8),
                      _offers(
                          context: context,
                          text: "Comprehensive performance metrics"),
                      const Gap(5),
                      _offers(context: context, text: "Win Rate Breakdown"),
                      const Gap(5),
                      _offers(
                          context: context, text: "Client Behaviour Insights"),
                      const Gap(5),
                      _offers(
                          context: context, text: "Service-type Success rates"),
                    ],
                  ),
                  const Gap(30),
                  OrderStatusButton(
                      outerPadding: EdgeInsets.symmetric(horizontal: 10.0),
                      height: context.height * 0.058,
                      text: "Subscribe now!!",
                      buttonColor: PrimaryColors.darkGreenColor)
                ],
              ).padding(
                EdgeInsets.symmetric(
                  horizontal: 13.0,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _offers({required BuildContext context, required String text}) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: PrimaryColors.whiteColor,
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: const EdgeInsets.all(1.0),
            child: Icon(
              Icons.check,
              size: 15,
              color: PrimaryColors.darkGreenColor,
            ),
          ),
        ),
        Gap(8),
        Text(
          text,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontSize: 12, color: PrimaryColors.fullBlack),
        ),
      ],
    );
  }
}
