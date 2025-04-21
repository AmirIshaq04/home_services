import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SavedProviders extends StatelessWidget {
  const SavedProviders({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      appBar: CustomAppBar(
        showUnderline: true,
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
        text: "Saved Providers",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      body: Column(
        children: [
          Gap(10),
          Container(
            height: context.height * 0.15,
            decoration: BoxDecoration(
              color: PrimaryColors.whiteColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: PrimaryColors.lightGray),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                  ),
                  child: SizedBox(
                      height: double.infinity,
                      child: Stack(
                        children: [
                          ImageView(
                            Assets.images.professional.providersImage.path,
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Container(
                                padding: EdgeInsets.all(5.0),
                                decoration: BoxDecoration(
                                    color: PrimaryColors.whiteColor,
                                    shape: BoxShape.circle),
                                child: Icon(
                                  Icons.favorite,
                                  size: 14,
                                  color: Color(0xffF44336),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Andy Omena",
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 16,
                                  color: PrimaryColors.servicesHomeColor,
                                ),
                      ),
                      const Gap(5),
                      Text(
                        "Best Home cleaning company which provides services.",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              color: PrimaryColors.servicesHomeColor,
                            ),
                      ),
                      const Gap(5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 18,
                                color: PrimaryColors.starColor,
                              ),
                              const Gap(5),
                              Text(
                                "4.5",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontSize: 14,
                                      color: PrimaryColors.lightPurpleColor,
                                    ),
                              ),
                              const Gap(5),
                              Text(
                                "(201)",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontSize: 12,
                                      color: PrimaryColors.lightPurpleColor,
                                    ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 230, 236, 237),
                                  borderRadius: AppBorderRadius.BORDER_RADIUS_4,
                                  border: Border.all(
                                      color: PrimaryColors.darkPurple),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 4,
                                    right: 4,
                                    bottom: 2,
                                    top: 2,
                                  ),
                                  child: GestureDetector(
                                    onTap: () {},
                                    child: Text(
                                      "View",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontSize: 10,
                                            color: PrimaryColors.darkPurple,
                                          ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ],
                  ).padding(
                    EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
                  ),
                )
              ],
            ),
          ),
        ],
      ).padding(
        EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      ),
    );
  }
}
