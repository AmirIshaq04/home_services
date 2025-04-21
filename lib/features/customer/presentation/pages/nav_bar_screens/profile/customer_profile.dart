import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/tile_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomerProfile extends StatelessWidget {
  const CustomerProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      appBar: CustomAppBar(
        showUnderline: true,
        text: "Profile",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Gap(40),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.PROFILESETUP);
              },
              text: "Profile Setup",
              image: Assets.images.userProfile.smallPerson.path,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.APPSETTINGS);
              },
              text: "App Setting",
              image: Assets.images.userProfile.settings.path,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.SAVEDPROVIDERS);
              },
              text: "Saved",
              image: Assets.images.userProfile.smallHeart.path,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.REVIEWSSCREEN);
              },
              text: "Review & Ratings",
              image: Assets.images.userProfile.starProfile.path,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.LANGUAGESSCREEN);
              },
              text: "Language",
              image: Assets.images.userProfile.languages.path,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.DEACTIVATEACCOUNT);
              },
              text: "Deactivate Account",
              textColor: PrimaryColors.deactivateColor,
              image: Assets.images.userProfile.deactivate.path,
              imageColor: PrimaryColors.deactivateColor,
              chevronColor: PrimaryColors.deactivateColor,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {},
              text: "Delete Account",
              textColor: PrimaryColors.unsuccessfulTextColor,
              image: Assets.images.userProfile.deleteProfile.path,
              imageColor: PrimaryColors.unsuccessfulTextColor,
              chevronColor: PrimaryColors.unsuccessfulTextColor,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {},
              text: "Logout",
              image: Assets.images.userProfile.signOut.path,
            ),
            const Gap(40),
          ],
        ),
      ),
    );
  }
}
