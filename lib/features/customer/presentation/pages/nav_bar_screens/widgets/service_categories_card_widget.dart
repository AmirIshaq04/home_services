import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ServiceCategoriesCardWidget extends StatelessWidget {
  final String image;
  final String text;
  const ServiceCategoriesCardWidget(
      {super.key, required this.image, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ImageView(
          image,
          fit: BoxFit.cover,
        ),
        Gap(10),
        Container(
          alignment: Alignment.centerLeft,
          child: Text(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: PrimaryColors.darkPurple,
                ),
          ),
        ),
      ],
    );
  }
}
