import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/tile_widget.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/account_link/account_link_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/stripe_feature/stripe_feature_cubit.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfessionalProfile extends StatelessWidget {
  const ProfessionalProfile({super.key});

  Future<void> openStripeOnboarding(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    debugPrint("🚀 Launching Stripe URL: $uri");
    if (await canLaunchUrl(uri)) {
      final launched =
          await launchUrl(uri, mode: LaunchMode.externalApplication);
      debugPrint("✅ Launched: $launched");
    } else {
      debugPrint('❌ Cannot launch URL: $url');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Cannot launch Stripe URL")),
      );
    }
  }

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
              text: "Get Paid",
              onTap: () async {
                // final userId = "68402277fce24cc36309de4c";
                // context
                //     .read<StripeFeatureCubit>()
                //     .createStripeAccount(userId: userId);
                // final url = await context
                //     .read<AccountLinkCubit>()
                //     .accountLink(userId: userId);
                final userId = "68402277fce24cc36309de4c";

                await context
                    .read<StripeFeatureCubit>()
                    .createStripeAccount(userId: userId);

                final url = await context
                    .read<AccountLinkCubit>()
                    .accountLink(userId: userId);

                debugPrint("🌐 Stripe Onboarding URL returned: $url");

                if (url != null) {
                  await openStripeOnboarding(context, url);
                } else {
                  debugPrint("❌ URL is null. Something went wrong.");
                }
              },
              image: Assets.images.userProfile.payment,
            ),
            const Gap(40),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.PROFILEINFORMATION);
              },
              text: "Profile Information",
              image: Assets.images.userProfile.smallPerson.path,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.SERVICELISTING);
              },
              text: "Service Listing",
              image: Assets.images.userProfile.settings.path,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.PROFESSIONALREVIEWS);
              },
              text: "Review & Ratings",
              image: Assets.images.userProfile.smallHeart.path,
            ),
            const Gap(25),
            TileWidget(
              onTap: () {
                navigationService.to(name: Routes.PAYMENTMANAGEMENT);
              },
              text: "Payment Management",
              image: Assets.images.userProfile.starProfile.path,
            ),
            const Gap(10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 21.0, vertical: 0),
              child: Column(
                children: [
                  Row(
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
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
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
                  Divider(
                    color: PrimaryColors.lightGray,
                  )
                ],
              ),
            ),
            const Gap(25),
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
