import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/show_categories/show_categories_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/tile_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/widgets/custom_image_view.dart';

class AccountScreenProfessional extends StatefulWidget {
  const AccountScreenProfessional({super.key});

  @override
  State<AccountScreenProfessional> createState() => _AccountScreenProfessionalState();
}

class _AccountScreenProfessionalState extends State<AccountScreenProfessional> {
  @override
  void initState() {
    context.read<ShowCategoriesCubit>().showCategories();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        backgrounColor: PrimaryColors.whiteColor,
        showUnderline: true,
        text: "Account",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: const Color(0xff181818),
            ),
      ),
      backgroundColor: PrimaryColors.grayScaffoldColor,
      body: Column(
        children: [
          _body(context),
        ],
      ).padding(
        EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 55,
              child: ImageView(Assets.images.userProfile.customerProfile.path)
                  .center(),
            ),
            Positioned(
              bottom: 4,
              right: 7,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: PrimaryColors.darkGreenColor,
                child: ImageView(
                  Assets.images.userProfile.pencil.path,
                  height: context.height * 0.012,
                ),
              ),
            )
          ],
        ),
        const Gap(10),
        Text(
          "williamsrock@gmail.com",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 16,
                color: PrimaryColors.darkPurple,
              ),
        ),
        const Gap(30),
        Container(
          decoration: BoxDecoration(
            color: PrimaryColors.whiteColor,
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          ),
          child: Column(
            children: [
              TileWidget(
              showChevronAndDivider: false,
                onTap: () {
                  navigationService.to(name: Routes.PROFILEINFORMATION);
                },
                text: "Profile Information",
                image: Assets.images.userProfile.smallPerson.path,
              ),
              const Gap(6),
              TileWidget(
                showChevronAndDivider: false,
                onTap: () {
                  navigationService.to(name: Routes.SETTINGSSCREEN);
                },
                text: "Settings",
                image: Assets.images.userProfile.settings.path,
              ),
            ],
          ).padding(
            EdgeInsets.symmetric(vertical: 7.0),
          ),
        ),
        const Gap(20),
        Container(
          decoration: BoxDecoration(
            color: PrimaryColors.whiteColor,
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          ),
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        navigationService.to(name: Routes.SHOWNOTIFICATIONS);
                      },
                      child: Row(
                        children: [
                          Icon(
                            Icons.notifications_outlined,
                            size: context.height * 0.025,
                            color: PrimaryColors.servicesHomeColor,
                          ),
                          const Gap(13),
                          Text(
                            "Notifications",
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontSize: 16,
                                  color: PrimaryColors.profileTileColor,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(8, 0),
                      child: Transform.scale(
                        scale: 0.6,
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
              TileWidget(
               showChevronAndDivider: false,
                onTap: () {
                  navigationService.to(name: Routes.PROFESSIONALREVIEWS);
                },
                text: "Review & Ratings",
                iconData: Icons.star_outline,
              ),
              const Gap(5)
            ],
          ).padding(
            EdgeInsets.symmetric(vertical: 7.0),
          ),
        ),
        const Gap(20),
        Container(
          decoration: BoxDecoration(
            color: PrimaryColors.whiteColor,
            borderRadius: AppBorderRadius.BORDER_RADIUS_8,
          ),
          child: TileWidget(
          showChevronAndDivider: false,
            onTap: () {},
            text: "Logout",
            image: Assets.images.userProfile.signOut.path,
          ).padding(
            EdgeInsets.symmetric(vertical: 10.0),
          ),
        ),
      ],
    );
  }
}
