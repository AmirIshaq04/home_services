import 'dart:io';

import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';



class UploadingWidget extends StatelessWidget {
  const UploadingWidget({
    super.key,
    required this.onTap,
    this.file,
  });

  final VoidCallback onTap;
  final File? file;

  @override
  Widget build(BuildContext context) {
    final isImage = file != null && _isImage(file!.path);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: context.height * 0.25, // Set a fixed height for image space
        decoration: BoxDecoration(
          color: PrimaryColors.whiteColor,
          borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          border: Border.all(color: PrimaryColors.dimBlack),
        ),
        child: file == null
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ImageView(
                      Assets.images.professional.upload.path,
                      height: context.height * 0.05,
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
              )
            : isImage
                ? ClipRRect(
                    borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                    child: Image.file(
                      file!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  )
                : Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.insert_drive_file,
                          size: context.height * 0.07,
                          color: Colors.grey,
                        ),
                        const Gap(12),
                        Text(
                          "Tap to change file",
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: PrimaryColors.darkBlack,
                                    fontSize: 16,
                                  ),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }

  bool _isImage(String path) {
    final lower = path.toLowerCase();
    return lower.endsWith('.png') ||
        lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.gif') ||
        lower.endsWith('.bmp') ||
        lower.endsWith('.webp');
  }
}
