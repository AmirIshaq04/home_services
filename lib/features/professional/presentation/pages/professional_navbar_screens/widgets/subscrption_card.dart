import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SubscriptionCard extends StatelessWidget {
  final String title;
  final String price;
  final String duration;
  final List<String> features;
  final bool isSelected;
  final bool isOffer;
  final String? originalPrice;

  const SubscriptionCard({
    super.key,
    required this.title,
    required this.price,
    required this.duration,
    required this.features,
    this.isSelected = false,
    this.isOffer = false,
    this.originalPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          EdgeInsets.only(left: 15.0, right: 20.0, top: 20.0, bottom: 30.0),
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: PrimaryColors.whiteColor,
        border: Border.all(
            color:
                isSelected ? PrimaryColors.lightGray : PrimaryColors.lightGray),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 16,
                      color: PrimaryColors.deactivateAccountColor)),
              if (isOffer)
                Container(
                  margin: EdgeInsets.only(left: 14.0),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                      color: PrimaryColors.deactivateColor,
                      borderRadius: AppBorderRadius.BORDER_RADIUS_12),
                  child: Text(
                    "Limited time Offer",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 10, color: PrimaryColors.whiteColor),
                  ),
                ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                duration,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 14, color: PrimaryColors.servicesHomeColor),
              ),
              Text(
                "\$ $price",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 24, color: PrimaryColors.darkGreenColor),
              ),
              if (originalPrice != null)
                Text(
                  "\$ $originalPrice",
                  style: TextStyle(
                    fontSize: 14,
                    color: PrimaryColors.lightBlack,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: PrimaryColors.lightBlack,
                  ),
                ),
            ],
          ),
          const Gap(5),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(features.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                    bottom: index != features.length - 1 ? 8 : 0),
                child: Row(
                  children: [
                    ImageView(
                      Assets.images.professional.coins.path,
                      height: context.height * 0.03,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        features[index],
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: PrimaryColors.deactivateAccountColor,
                              fontSize: 14,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
