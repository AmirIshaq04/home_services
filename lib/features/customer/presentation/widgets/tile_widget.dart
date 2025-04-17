import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class TileWidget extends StatelessWidget {
  final String text;
  final Color? imageColor;
  final Color? textColor;
  final IconData? iconData;
  final Color? chevronColor;
  final String? image;
  final Widget? trailingWidget;
  final Function() onTap;
  const TileWidget(
      {super.key,
      this.chevronColor,
      required this.text,
      this.image,
      this.trailingWidget,
      this.iconData,
      this.imageColor,
      this.textColor,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 21.0, vertical: 0),
      child: Column(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              child: Row(
                children: [
                  iconData != null
                      ? Icon(
                          iconData,
                          size: context.height * 0.025,
                          color: PrimaryColors.favoriteColor,
                        )
                      : ImageView(
                          image ?? "",
                          color: imageColor,
                          height: context.height * 0.025,
                        ),
                  const Gap(13),
                  Expanded(
                    child: Text(
                      text,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontSize: 16,
                            color: textColor ?? PrimaryColors.profileTileColor,
                          ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: chevronColor ?? PrimaryColors.fullBlack,
                  ),
                ],
              ),
            ),
          ),
          const Gap(10),
          Divider(
            color: PrimaryColors.lightGray,
          )
        ],
      ),
    );
  }
}
