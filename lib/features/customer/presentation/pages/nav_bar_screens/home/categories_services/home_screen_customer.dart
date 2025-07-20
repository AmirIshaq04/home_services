import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/show_categories/show_categories_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/show_categories/show_categories_state.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/widgets/providers_card_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/widgets/service_categories_card_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/widgets/services_card_widget.dart';
import 'package:beatask_flutter/features/professional/data/models/home/service_categories_model.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/search_widget.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/services_widget.dart';
import 'package:beatask_flutter/features/widgets/home_profile_header.dart';
import 'package:beatask_flutter/features/widgets/shimmars/customer_home_category_shimmar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class HomeScreenCustomer extends StatefulWidget {
  const HomeScreenCustomer({
    super.key,
  });

  @override
  State<HomeScreenCustomer> createState() => _HomeScreenCustomerState();
}

class _HomeScreenCustomerState extends State<HomeScreenCustomer> {
  final TextEditingController serachController = TextEditingController();
  @override
  void initState() {
    context.read<ShowCategoriesCubit>().showCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: PrimaryColors.grayScaffoldColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              const Gap(20),
              _header(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final List<ServiceCategoriesModel> categoryList =
        ServiceCategoriesModel.serviceList;
    return Column(
      children: [
        Column(
          children: [
            HomeProfileHeader(
              icon: Icons.notifications_outlined,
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
            ServicesWidget(
              text: "Service Categories",
              onTap: () {
                navigationService.to(name: Routes.SEEALLCATEGORIES);
              },
            ),
            const Gap(15),
            BlocConsumer<ShowCategoriesCubit, ShowCategoriesState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state is ShowCategoriesLoading) {
                  return CustomerHomeCategoryShimmar(
                    crossAxisCount: 3,
                    childAspectRatio: 0.8,
                    itemCount: 6,
                  );
                }
                if (state is ShowCategoriesLoaded) {
                  final category = state.categories.length > 6
                      ? state.categories.sublist(0, 6)
                      : state.categories;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: category.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 0.8,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final baseUrl =
                          'https://8dcdd893253b.ngrok-free.app/uploads/';
                      return ServiceCategoriesCardWidget(
                        image: '$baseUrl${category[index].image}',
                        text: category[index].name,
                      );
                    },
                  );
                }
                return CustomerHomeCategoryShimmar(
                  crossAxisCount: 3,
                  childAspectRatio: 0.8,
                  itemCount: 6,
                );
              },
            ),
          ],
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(20),
        Column(
          children: [
            ServicesWidget(
              text: "Home Improvement",
              onTap: () {
                navigationService.to(name: Routes.SEEALLSERVICE);
              },
            ).padding(
              EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
            ),
            const Gap(15),
            SizedBox(
              height: context.height * 0.28,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: BouncingScrollPhysics(),
                itemCount: 4,
                itemBuilder: (context, index) {
                  return ServicesCardWidget(
                    image: Assets.images.professional.image1.path,
                    serviceNameText: "Home Care",
                    descriptionText:
                        "Top Home Services with experienced workers",
                    price: "\$98",
                    viewText: "View",
                    onTap: () {
                      navigationService.to(name: Routes.SERVICEDETAILSSCREEN);
                    },
                  ).padding(
                    EdgeInsets.only(left: 15.0),
                  );
                },
              ),
            ),
          ],
        ),
        const Gap(20),
        ServicesWidget(
          text: "Top Rated Experts",
          onTap: () {},
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ProvidersCardWidget(
                image: Assets.images.professional.providersImage.path,
                providerName: "Andy Omena",
                ratingPoint: "4.6",
                totalRatingCount: "(20)",
                onTap: () {
                  navigationService.to(name: Routes.PROVIDERINFO);
                },
                viewText: "View",
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "Cleaning",
          onTap: () {
            navigationService.to(name: Routes.SEEALLSERVICE);
          },
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ServicesCardWidget(
                image: Assets.images.professional.image1.path,
                serviceNameText: "Cleaning",
                descriptionText: "Professional home and office cleaning",
                price: "\$98",
                viewText: "View",
                onTap: () {
                  navigationService.to(name: Routes.SERVICEDETAILSSCREEN);
                },
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "Top Rated Experts",
          onTap: () {
            navigationService.to(name: Routes.SEEALLSERVICE);
          },
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ProvidersCardWidget(
                image: Assets.images.professional.providersImage.path,
                providerName: "Andy Omena",
                ratingPoint: "4.6",
                totalRatingCount: "(20)",
                onTap: () {
                  navigationService.to(name: Routes.PROVIDERINFO);
                },
                viewText: "View",
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "IT & Design",
          onTap: () {
            navigationService.to(name: Routes.SEEALLSERVICE);
          },
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ServicesCardWidget(
                image: Assets.images.professional.image1.path,
                serviceNameText: "software development",
                descriptionText:
                    "Software development of business application.",
                price: "\$98",
                viewText: "View",
                onTap: () {
                  navigationService.to(name: Routes.SERVICEDETAILSSCREEN);
                },
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "Top Rated Experts",
          onTap: () {},
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ProvidersCardWidget(
                image: Assets.images.professional.providersImage.path,
                providerName: "Andy Omena",
                ratingPoint: "4.6",
                totalRatingCount: "(20)",
                onTap: () {
                  navigationService.to(name: Routes.PROVIDERINFO);
                },
                viewText: "View",
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "Plumbing",
          onTap: () {
            navigationService.to(name: Routes.SEEALLSERVICE);
          },
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ServicesCardWidget(
                image: Assets.images.professional.image1.path,
                serviceNameText: "Plumbing",
                descriptionText: "Expert plumbing repairs and installations.",
                price: "\$98",
                viewText: "View",
                onTap: () {
                  navigationService.to(name: Routes.SERVICEDETAILSSCREEN);
                },
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "Top Rated Experts",
          onTap: () {},
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ProvidersCardWidget(
                image: Assets.images.professional.providersImage.path,
                providerName: "Andy Omena",
                ratingPoint: "4.6",
                totalRatingCount: "(20)",
                onTap: () {
                  navigationService.to(name: Routes.PROVIDERINFO);
                },
                viewText: "View",
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "Pet care",
          onTap: () {
            navigationService.to(name: Routes.SEEALLSERVICE);
          },
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ServicesCardWidget(
                image: Assets.images.professional.image1.path,
                serviceNameText: "Grooming",
                descriptionText:
                    "Expert groomer for your pet’s grooming services.",
                price: "\$98",
                viewText: "View",
                onTap: () {
                  navigationService.to(name: Routes.SERVICEDETAILSSCREEN);
                },
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "Top Rated Experts",
          onTap: () {},
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ProvidersCardWidget(
                image: Assets.images.professional.providersImage.path,
                providerName: "Andy Omena",
                ratingPoint: "4.6",
                totalRatingCount: "(20)",
                onTap: () {
                  navigationService.to(name: Routes.PROVIDERINFO);
                },
                viewText: "View",
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "Wellness",
          onTap: () {
            navigationService.to(name: Routes.SEEALLSERVICE);
          },
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ServicesCardWidget(
                image: Assets.images.professional.image1.path,
                serviceNameText: "Yoga Class",
                descriptionText: "Yoga class for mental and physical health",
                price: "\$98",
                viewText: "View",
                onTap: () {
                  navigationService.to(name: Routes.SERVICEDETAILSSCREEN);
                },
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
        const Gap(20),
        ServicesWidget(
          text: "Top Rated Experts",
          onTap: () {
            navigationService.to(name: Routes.SEEALLSERVICE);
          },
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
        const Gap(15),
        SizedBox(
          height: context.height * 0.28,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return ProvidersCardWidget(
                image: Assets.images.professional.providersImage.path,
                providerName: "Andy Omena",
                ratingPoint: "4.6",
                totalRatingCount: "(20)",
                onTap: () {
                  navigationService.to(name: Routes.PROVIDERINFO);
                },
                viewText: "View",
              ).padding(
                EdgeInsets.only(left: 15.0),
              );
            },
          ),
        ),
      ],
    );
  }
}
