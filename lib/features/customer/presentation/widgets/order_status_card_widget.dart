import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OrderStatusCardWidget extends StatelessWidget {
  final String text;
  final String date;
  final String subText;
  final String status;
  final String name;
  final Function()? onTap;
  final Color statusButtonColor;
  final Color statusTextColor;
  const OrderStatusCardWidget(
      {super.key,
      t,
      required this.text,
      required this.date,
      required this.subText,
      this.onTap,
      required this.status,
      required this.name,
      required this.statusButtonColor,
      required this.statusTextColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: PrimaryColors.whiteColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: PrimaryColors.lightGray),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.all(
                Radius.circular(15),
              ),
              child: ImageView(
                Assets.images.professional.providersImage.path,
                height: context.height * 0.15,
              ),
            ),
            Expanded(
              child: SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          text,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontSize: 16,
                                    color: PrimaryColors.darkGreenColor,
                                  ),
                        ),
                        Text(
                          date,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontSize: 10,
                                color: PrimaryColors.servicesHomeColor,
                              ),
                        ),
                      ],
                    ),
                    const Gap(10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          subText,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontSize: 12,
                                color: PrimaryColors.servicesHomeColor,
                              ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                            color: statusButtonColor,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 5.0, right: 5.0, bottom: 5.0, top: 4.0),
                            child: Text(
                              status,
                              style:
                                  Theme.of(context).textTheme.bodySmall?.copyWith(
                                        fontSize: 9,
                                        color: statusTextColor,
                                      ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(10),
                    Container(
                      decoration: BoxDecoration(
                        color: PrimaryColors.bookingCardContainerColor,
                        borderRadius: AppBorderRadius.BORDER_RADIUS_25,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            name,
                            style:
                                Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontSize: 14,
                                      color: PrimaryColors.servicesHomeColor,
                                    ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: PrimaryColors.darkGreenColor,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: ImageView(
                                Assets.images.userProfile.message,
                              ),
                            ),
                          )
                        ],
                      ).padding(
                        EdgeInsets.only(
                          bottom: 5.0,
                          top: 5.0,
                          left: 7.0,
                          right: 7.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ).padding(
                EdgeInsets.symmetric(vertical: 5, horizontal: 7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
