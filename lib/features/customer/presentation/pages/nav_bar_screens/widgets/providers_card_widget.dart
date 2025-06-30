import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProvidersCardWidget extends StatelessWidget {
  final String image;
  final String providerName;
  final String ratingPoint;
  final String totalRatingCount;
  final String viewText;
  final Function() onTap;

  const ProvidersCardWidget({
    super.key,
    required this.image,
    required this.providerName,
    required this.ratingPoint,
    required this.totalRatingCount,
    required this.viewText,
    required this.onTap,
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
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                  padding: EdgeInsets.all(5.0),
                  decoration: BoxDecoration(
                    color: PrimaryColors.whiteColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.favorite_outline,
                    size: 16,
                    color: PrimaryColors.favoriteColor,
                  ),
                ),
              ),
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
                      providerName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: PrimaryColors.servicesHomeColor,
                            fontSize: 15,
                          ),
                    ),
                    const Gap(5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: 15,
                              color: PrimaryColors.starColor,
                            ),
                            const Gap(5),
                            Text(
                              ratingPoint,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontSize: 14,
                                    color: PrimaryColors.lightPurpleColor,
                                  ),
                            ),
                            const Gap(5),
                            Text(
                              totalRatingCount,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: PrimaryColors.lightPurpleColor,
                                  ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: onTap,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 2.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color.fromARGB(255, 230, 236, 237),
                                borderRadius: AppBorderRadius.BORDER_RADIUS_4,
                                border: Border.all(
                                  color: PrimaryColors.darkPurple,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 2,
                                ),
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
