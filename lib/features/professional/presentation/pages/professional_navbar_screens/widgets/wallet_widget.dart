import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class WalletWidget extends StatelessWidget {
  final Function() onTap1;
   final Function() onTap2;
  const WalletWidget({super.key, required this.onTap1,required this.onTap2});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PrimaryColors.whiteColor,
        borderRadius: AppBorderRadius.BORDER_RADIUS_19,
        border: Border.all(
          color: PrimaryColors.lightGray,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Available Balance",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 16,
                          color: PrimaryColors.lightGray,
                        ),
                  ),
                  Text(
                    "\$200",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 37,
                          color: PrimaryColors.fullBlack,
                        ),
                  ),
                  const Gap(5),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: PrimaryColors.paymentWalletTodayEarning,
                      borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "+233",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  fontSize: 12,
                                  color: PrimaryColors.charcoalGray,
                                  fontWeight: FontWeight.w500),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child:
                              Icon(Icons.circle, size: 4, color: Colors.grey),
                        ),
                        Text(
                          "Today",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  fontSize: 12,
                                  color: PrimaryColors.charcoalGray,
                                  fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              ImageView(
                Assets.images.professional.becomingRich.path,
                height: context.height * 0.15,
              ),
            ],
          ),
          const Gap(15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: containerWidget(context: context, text: "Withdraw",onTap: onTap1),
              ),
              const Gap(20),
              Expanded(
                child: containerWidget(context: context, text: "Accounts",onTap: onTap2),
              ),
            ],
          ),
        ],
      ).padding(
        EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      ),
    );
  }

  Widget containerWidget({
    required BuildContext context,
    required String text,
    required Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: AppBorderRadius.BORDER_RADIUS_22,
          color: PrimaryColors.lightGray,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 7.0, horizontal: 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 18,
                      color: PrimaryColors.servicesHomeColor,
                    ),
              ),
              const Gap(10),
              Container(
                decoration: BoxDecoration(
                  color: PrimaryColors.servicesHomeColor,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: ImageView(
                    Assets.images.professional.arrowDownRight.path,
                    height: context.height * 0.020,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
