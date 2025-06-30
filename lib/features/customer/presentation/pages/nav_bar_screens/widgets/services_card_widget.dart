import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ServicesCardWidget extends StatelessWidget {
  final String image;
  final String serviceNameText;
  final String descriptionText;
  final String price;
  final String viewText;
  final Function() onTap;
  const ServicesCardWidget({
    super.key,
    required this.image,
    required this.serviceNameText,
    required this.descriptionText,
    required this.price,
    required this.onTap,
    required this.viewText,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: context.height * 0.27,
        width: context.height * 0.20,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: PrimaryColors.lightGray),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ImageView(
              image,
              fit: BoxFit.cover,
              height: double.infinity,
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: PrimaryColors.whiteColor.withOpacity(0.9),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      overflow: TextOverflow.ellipsis,
                      serviceNameText,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: PrimaryColors.servicesHomeColor,
                            fontSize: 15,
                          ),
                    ),
                    const Gap(5),
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        descriptionText,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w300,
                                  color: PrimaryColors.servicesHomeColor,
                                  fontSize: 12,
                                ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        softWrap: true,
                      ),
                    ),
                    const Gap(5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          price,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: PrimaryColors.darkGreenColor,
                                    fontSize: 18,
                                  ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap: true,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 2.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 230, 236, 237),
                              borderRadius: AppBorderRadius.BORDER_RADIUS_12,
                              border:
                                  Border.all(color: PrimaryColors.darkPurple),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 5,
                                right: 5,
                                bottom: 2,
                                top: 2,
                              ),
                              child: GestureDetector(
                                onTap: onTap,
                                child: Text(
                                  viewText,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        fontSize: 10,
                                        color: PrimaryColors.darkPurple,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ).padding(
                  EdgeInsets.only(
                    left: 5,
                    right: 5,
                    top: 7,
                    bottom: 5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
