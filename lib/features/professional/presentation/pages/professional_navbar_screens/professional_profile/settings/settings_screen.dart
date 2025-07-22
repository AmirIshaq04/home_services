import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/tile_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      appBar: CustomAppBar(
        showUnderline: true,
        text: "Profile",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: const Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Gap(25),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.SERVICELISTING);
              },
              text: "Service Listing",
              image: Assets.images.professional.serviceListingImage.path,
            ),
            const Gap(15),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.PAYMENTMANAGEMENT);
              },
              text: "Payment Management",
              image: Assets.images.professional.wallet.path,
            ),
            const Gap(15),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.DEACTIVATEPROFESSIONAL);
              },
              text: "Deactivate Account",
              textColor: PrimaryColors.deactivateColor,
              image: Assets.images.userProfile.deactivate.path,
              imageColor: PrimaryColors.deactivateColor,
              chevronColor: PrimaryColors.deactivateColor,
            ),
            const Gap(15),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.DELETEACCOUNTPROFESSIONAL);
              },
              text: "Delete Account",
              textColor: PrimaryColors.unsuccessfulTextColor,
              image: Assets.images.userProfile.deleteProfile.path,
              imageColor: PrimaryColors.unsuccessfulTextColor,
              chevronColor: PrimaryColors.unsuccessfulTextColor,
            ),
          ],
        ).padding(
          EdgeInsets.symmetric(
            horizontal: 8.0,
          ),
        ),
      ),
    );
  }
}
