import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

class UploadingWidget extends StatelessWidget {
  const UploadingWidget({super.key,required this.onTap});
   final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 23.0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: PrimaryColors.whiteColor,
        borderRadius: AppBorderRadius.BORDER_RADIUS_8,
        border: Border.all(color: PrimaryColors.dimBlack),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: onTap,
            child: ImageView(
              Assets.images.professional.upload.path,
              height: context.height * 0.05,
            ),
          ),
          const Gap(12),
          Text(
            "Choose to upload file",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: PrimaryColors.darkBlack,
                  fontSize: 18,
                ),
          ),
          const Gap(5),
          Text(
            "Max Upload size 2mb.",
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: PrimaryColors.dimGrey,
                  fontSize: 12,
                ),
          ),
        ],
      ),
    );
  }
}
