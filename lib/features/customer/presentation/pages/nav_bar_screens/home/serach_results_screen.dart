import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/search_widget.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/services_widget.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SerachResultsScreen extends StatefulWidget {
  final String selectedText;
  SerachResultsScreen({super.key, required this.selectedText});

  @override
  State<SerachResultsScreen> createState() => _SerachResultsScreenState();
}

class _SerachResultsScreenState extends State<SerachResultsScreen> {
  TextEditingController serachController = TextEditingController();
  @override
  void initState() {
    serachController = TextEditingController(text: widget.selectedText);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    serachController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Gap(20),
              _body(context),
            ],
          ).padding(
            EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SearchWidget(
          icon: Icons.chevron_left,
          readOnly: false,
          controller: serachController,
          onTap: () {},
          postfixIcon: CupertinoIcons.xmark,
          postfixOnTap: () {
            serachController.clear();
            serachController.selection =
                const TextSelection.collapsed(offset: 0);
          },
          hintText: 'Search...',
        ),
        const Gap(15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  "Search Results",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 20,
                        color: PrimaryColors.darkBlack,
                      ),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 7, vertical: 6),
                  decoration: BoxDecoration(
                    color: PrimaryColors.whiteColor,
                    borderRadius: AppBorderRadius.BORDER_RADIUS_19,
                    border: Border.all(color: PrimaryColors.lightGray),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Sort",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 13,
                              color: PrimaryColors.darkBlack,
                            ),
                      ),
                      const Gap(5),
                      ImageView(
                        Assets.images.userProfile.sort,
                        height: context.height * 0.02,
                      ),
                    ],
                  ),
                ),
                const Gap(15),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 7, vertical: 6),
                  decoration: BoxDecoration(
                    color: PrimaryColors.whiteColor,
                    borderRadius: AppBorderRadius.BORDER_RADIUS_19,
                    border: Border.all(color: PrimaryColors.lightGray),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Filters",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              color: PrimaryColors.darkBlack,
                            ),
                      ),
                      const Gap(5),
                      ImageView(
                        Assets.images.userProfile.fillter,
                        height: context.height * 0.02,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        const Gap(23),
        _resultCards(),
        const Gap(10),
        ServicesWidget(text: "Providers"),
        const Gap(15),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 4,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.8,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: PrimaryColors.lightGray),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ImageView(
                            Assets.images.professional.providersImage.path,
                            fit: BoxFit.cover,
                            height: double.infinity,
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
                                  Icons.favorite_outline,
                                  size: 16,
                                  color: PrimaryColors.favoriteColor,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(8),
                                topRight: Radius.circular(8),
                              ),
                              child: Container(
                                color: PrimaryColors.whiteColor,
                                child: Column(
                                  mainAxisSize:
                                      MainAxisSize.min, // Add this line
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Andy Omena",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            color:
                                                PrimaryColors.servicesHomeColor,
                                            fontSize: 15,
                                          ),
                                    ),
                                    const Gap(5),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              size: 15,
                                              color: PrimaryColors.starColor,
                                            ),
                                            const Gap(5),
                                            Text(
                                              "4.6",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    fontSize: 14,
                                                    color: PrimaryColors
                                                        .lightPurpleColor,
                                                  ),
                                            ),
                                            const Gap(5),
                                            Text(
                                              "(20)",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    fontSize: 12,
                                                    color: PrimaryColors
                                                        .lightPurpleColor,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Color.fromARGB(
                                                255, 230, 236, 237),
                                            borderRadius:
                                                AppBorderRadius.BORDER_RADIUS_4,
                                            border: Border.all(
                                                color:
                                                    PrimaryColors.darkPurple),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              left: 4,
                                              right: 4,
                                              bottom: 2,
                                              top: 2,
                                            ),
                                            child: Text(
                                              "View",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium
                                                  ?.copyWith(
                                                    fontSize: 10,
                                                    color: PrimaryColors
                                                        .darkPurple,
                                                  ),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ).padding(
                                  EdgeInsets.only(
                                    left: 5,
                                    right: 5,
                                    top: 7,
                                    bottom: 5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const Gap(20),
      ],
    );
  }

  Widget _resultCards() {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 6,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: PrimaryColors.lightGray),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ImageView(
                        Assets.images.professional.image1.path,
                        fit: BoxFit.cover,
                        height: double.infinity,
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                          child: Container(
                            color: PrimaryColors.whiteColor,
                            child: Column(
                              mainAxisSize: MainAxisSize.min, // Add this line
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Home Care",
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: PrimaryColors.servicesHomeColor,
                                        fontSize: 15,
                                      ),
                                ),
                                const Gap(5),
                                SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    "Top Home Services with experienced workers",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w300,
                                          color:
                                              PrimaryColors.servicesHomeColor,
                                          fontSize: 12,
                                        ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: true,
                                  ),
                                ),
                                const Gap(5),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "\$98",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w300,
                                            color: PrimaryColors.darkGreenColor,
                                            fontSize: 18,
                                          ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      softWrap: true,
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color:
                                            Color.fromARGB(255, 230, 236, 237),
                                        borderRadius:
                                            AppBorderRadius.BORDER_RADIUS_4,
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
                                    )
                                  ],
                                ),
                              ],
                            ).padding(
                              EdgeInsets.only(
                                left: 5,
                                right: 5,
                                top: 7,
                                bottom: 5, // Add bottom padding
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
