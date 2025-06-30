import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomeProfileHeader extends StatelessWidget {
  final IconData icon;
  const HomeProfileHeader({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding:
              EdgeInsets.only(right: 15.0, left: 5.0, bottom: 5.0, top: 5.0),
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.BORDER_RADIUS_26,
            color: PrimaryColors.whiteColor,
            border: Border.all(
              color: PrimaryColors.lightGray,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 17,
                child: ImageView(
                    Assets.images.professional.professionalProfileP.path),
              ),
              const Gap(5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Good Afternoon",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: PrimaryColors.lightBlack,
                        ),
                  ),
                  Text(
                    "John Doe",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: PrimaryColors.darkBlack,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: PrimaryColors.whiteColor,
            shape: BoxShape.circle,
            border: Border.all(color: PrimaryColors.lightGray),
          ),
          child: Icon(
            size: 20,
            icon,
            color: PrimaryColors.darkBlack,
          ),
        ),
      ],
    );
  }
}
