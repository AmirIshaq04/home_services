// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AllServicesCardWidget extends StatelessWidget {
  final String image;
  final String providerName;
  final String serviceName;
  final String price;
  final String rating;
  final String totalrating;
  const AllServicesCardWidget({
    super.key,
    required this.image,
    required this.providerName,
    required this.serviceName,
    required this.price,
    required this.rating,
    required this.totalrating,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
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
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5.0),
                      decoration: BoxDecoration(
                        color: PrimaryColors.whiteColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.favorite_outline,
                        size: 16,
                        color: PrimaryColors.darkGreenColor,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Container(
                      padding: const EdgeInsets.all(5.0),
                      decoration: BoxDecoration(
                        color: PrimaryColors.whiteColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        CupertinoIcons.arrow_right,
                        size: 14,
                        color: PrimaryColors.darkGreenColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              top: 110,
              left: 0,
              right: 0,
              child: SizedBox(
                child: Container(
                  decoration: BoxDecoration(
                      color: PrimaryColors.whiteColor.withOpacity(0.9),
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8))),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        overflow: TextOverflow.ellipsis,
                        providerName,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: PrimaryColors.servicesHomeColor,
                                  fontSize: 15,
                                ),
                      ),
                      const Gap(2),
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          serviceName,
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
                      const Gap(2),
                      Text(
                        "Starting From",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w300,
                              color: PrimaryColors.servicesHomeColor,
                              fontSize: 11,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        softWrap: true,
                      ),
                      const Gap(2),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            price,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: PrimaryColors.darkGreenColor,
                                  fontSize: 18,
                                ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                          ),
                        ],
                      ),
                      const Gap(2),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            size: 15,
                            color: PrimaryColors.starColor,
                          ),
                          const Gap(5),
                          Text(
                            rating,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                  fontSize: 14,
                                  color: PrimaryColors.lightPurpleColor,
                                ),
                          ),
                          const Gap(5),
                          Text(
                            totalrating,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontSize: 12,
                                      color: PrimaryColors.lightPurpleColor,
                                    ),
                          ),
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
            ),
          ],
        ),
      ),
    );
  }
}
