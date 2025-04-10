import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/professional/data/models/home/service_gategories_model.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/search_widget.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/services_widget.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomeScreenCustomer extends StatelessWidget {
  HomeScreenCustomer({
    super.key,
  });
  final TextEditingController serachController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              const Gap(20),
              _header(context),
            ],
          ).padding(
            EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final List<ServiceGategoriesModel> categoryList =
        ServiceGategoriesModel.serviceList;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.only(
                  right: 15.0, left: 5.0, bottom: 5.0, top: 5.0),
              decoration: BoxDecoration(
                borderRadius: AppBorderRadius.BORDER_RADIUS_26,
                color: Color(0xffFFFFFF),
                border: Border.all(
                  color: PrimaryColors.lightGray,
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 17,
                    child: ImageView(
                        Assets.images.professional.professionalProfileP.path),
                  ),
                  const Gap(5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Good Afternoon",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 11,
                              color: PrimaryColors.lightBlack,
                            ),
                      ),
                      Text(
                        "John Doe",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: PrimaryColors.darkBlack,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: PrimaryColors.whiteColor,
                shape: BoxShape.circle,
                border: Border.all(color: PrimaryColors.lightGray),
              ),
              child: Icon(
                size: 20,
                Icons.notifications_outlined,
                color: PrimaryColors.darkBlack,
              ),
            ),
          ],
        ),
        const Gap(25),
        SearchWidget(
          icon: Icons.search,
          readOnly: true,
          onTap: () {
            navigationService.to(name: Routes.SEARCHSCREEN);
          },
          hintText: "Serach for services",
        ),
        const Gap(30),
        ServicesWidget(text: "Service Categories"),
        const Gap(15),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: categoryList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.8,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return Column(
              children: [
                ImageView(
                  categoryList[index].image,
                  fit: BoxFit.cover,
                ),
                Gap(10),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    categoryList[index].text,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12,
                          color: PrimaryColors.darkPurple,
                        ),
                  ),
                ),
              ],
            );
          },
        ),
        const Gap(10),
        ServicesWidget(text: "Services"),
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
                                  mainAxisSize:
                                      MainAxisSize.min, // Add this line
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Home Care",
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
                                    SizedBox(
                                      width: double.infinity,
                                      child: Text(
                                        "Top Home Services with experienced workers",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w300,
                                              color: PrimaryColors
                                                  .servicesHomeColor,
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
                                                color: PrimaryColors
                                                    .darkGreenColor,
                                                fontSize: 18,
                                              ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          softWrap: true,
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
        ),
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
}
