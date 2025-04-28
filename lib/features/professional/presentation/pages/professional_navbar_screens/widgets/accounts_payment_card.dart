import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:flutter/material.dart';

class AccountsPaymentCard extends StatelessWidget {
  final String logoPath;
  final String title;
  final String subtitle;
  final bool showRadio;
  final bool isSelected;
  final VoidCallback? onTap;
  final VoidCallback? onDisconnect;

  const AccountsPaymentCard({
    super.key,
    required this.logoPath,
    required this.title,
    required this.subtitle,
    this.showRadio = true,
    this.isSelected = false,
    this.onTap,
    this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            ImageView(
              logoPath,
              width: 40,
              height: 40,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 18,
                        color: PrimaryColors.deactivateAccountColor),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 14, color: PrimaryColors.servicesHomeColor),
                  ),
                ],
              ),
            ),
            showRadio
                ? Radio<bool>(
                    value: true,
                    groupValue: isSelected,
                    onChanged: (val) {
                      if (onTap != null) onTap!();
                    },
                    activeColor: Colors.teal,
                  )
                : GestureDetector(
                    onTap: onDisconnect,
                    child: Container(
                      decoration: BoxDecoration(
                        color: PrimaryColors.documentscontainerColor,
                        borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                        border: Border.all(color: PrimaryColors.lightGray),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 5.0),
                        child: Text(
                          'Disconnect',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  fontSize: 12,
                                  color: PrimaryColors.disconnect),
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
