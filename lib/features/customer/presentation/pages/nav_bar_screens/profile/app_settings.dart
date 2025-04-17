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

class AppSettings extends StatelessWidget {
  const AppSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      appBar: CustomAppBar(
        leadingIcon: Icons.chevron_left,
        onTap: () {
          Navigator.pop(context);
        },
        leadingIconColor: Color(0xffB8B8B8),
        leadingText: "Back",
        leadingTextStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 16,
              color: Color(0xffB8B8B8),
            ),
        text: "App Settings",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: Column(
        children: [
          Gap(20),
          TileWidget(
            image: Assets.images.userProfile.warning.path,
            onTap: () {
              navigationService.to(name: Routes.PRIVACYPOLICY);
            },
            text: "Privacy & Policy",
          ),
          const Gap(30),
          TileWidget(
            onTap: () {
              navigationService.to(name: Routes.HELPANDSUPPORT);
            },
            text: "Help & Support",
            iconData: Icons.help_outline,
            image: Assets.images.userProfile.help.path,
          ),
          const Gap(15),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 21.0, vertical: 0),
            child: Row(
              children: [
                ImageView(
                  Assets.images.userProfile.alert.path,
                  color: PrimaryColors.favoriteColor,
                  height: context.height * 0.025,
                ),
                const Gap(13),
                Expanded(
                  child: Text(
                    "Notifications",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontSize: 16,
                          color: PrimaryColors.profileTileColor,
                        ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(8, 0),
                  child: Transform.scale(
                    scale: 0.7,
                    child: Switch(
                      activeColor: PrimaryColors.whiteColor,
                      activeTrackColor: PrimaryColors.darkGreenColor,
                      value: true,
                      onChanged: (value) {},
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: PrimaryColors.lightGray,
          ),
        ],
      ),
    );
  }
}
