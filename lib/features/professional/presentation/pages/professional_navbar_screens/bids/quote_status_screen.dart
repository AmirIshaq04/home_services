import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/unloack_overlay_widget.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/widgets/view_quote_status.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class QuoteStatusScreen extends StatelessWidget {
  final bool isSubscribed;

  const QuoteStatusScreen({super.key, required this.isSubscribed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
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
        text: "My Quotes",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: Stack(
        children: [
          _QuotesList(),
          if (!isSubscribed) UnloackOverlayWidget(),
        ],
      ),
    );
  }
}

class _QuotesList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Gap(20),
          Container(
              decoration: BoxDecoration(
                color: PrimaryColors.whiteColor,
                borderRadius: AppBorderRadius.BORDER_RADIUS_8,
                border: Border.all(color: PrimaryColors.lightGray),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ImageView(
                    Assets.images.professional.progress.path,
                    height: context.height * 0.02,
                  ),
                  const Gap(5),
                  Text(
                    "3",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 10, color: PrimaryColors.servicesHomeColor),
                  ),
                  const Gap(2),
                  Text(
                    "Submitted",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 10, color: PrimaryColors.servicesHomeColor),
                  ),
                  const Gap(5),
                  Text("•",
                      style: TextStyle(
                          fontSize: 12, color: PrimaryColors.darkPurple)),
                  const Gap(5),
                  Text(
                    "1",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 10, color: PrimaryColors.servicesHomeColor),
                  ),
                  const Gap(2),
                  Text(
                    "Viewed",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 10, color: PrimaryColors.servicesHomeColor),
                  ),
                  const Gap(5),
                  Text("•",
                      style: TextStyle(
                          fontSize: 12, color: PrimaryColors.darkPurple)),
                  const Gap(5),
                  Text(
                    "1",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 10, color: PrimaryColors.servicesHomeColor),
                  ),
                  const Gap(2),
                  Text(
                    "Error",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 10, color: PrimaryColors.servicesHomeColor),
                  ),
                ],
              ).padding(EdgeInsets.symmetric(horizontal: 7.0, vertical: 8.0))),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 15.0, vertical: 10.0),
                child: ViewQuoteStatus(),
              );
            },
          ),
        ],
      ),
    );
  }
}
