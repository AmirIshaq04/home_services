import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class TransactionAnalyticsWidget extends StatelessWidget {
  final String image;
  final String text;
  final String textId;
  final String addedWidhdrawAmount;
  final Color color;

  const TransactionAnalyticsWidget(
      {super.key,
      required this.image,
      required this.text,
      required this.textId,
      required this.addedWidhdrawAmount,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: PrimaryColors.whiteColor,
          borderRadius: AppBorderRadius.BORDER_RADIUS_12,
          border: Border.all(
            color: PrimaryColors.lightGray,
          ),
        ),
        child: Row(
          children: [
            ImageView(
              image,
              height: context.height * 0.02,
            ),
            const Gap(20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 14,
                        color: PrimaryColors.fullBlack,
                      ),
                ),
                //const Gap(5),
                Text(
                  textId,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 9,
                        color: PrimaryColors.lightGray,
                      ),
                ),
              ],
            ),
            Spacer(),
            Text(
              addedWidhdrawAmount,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    color: color,
                  ),
            ),
          ],
        ).padding(
          EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
        ));
  }
}
