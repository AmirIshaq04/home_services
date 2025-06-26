import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/get_all_services/get_all_services_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/widgets/providers_card_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/widgets/service_categories_card_widget.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/widgets/services_card_widget.dart';
import 'package:beatask_flutter/features/professional/data/models/home/service_categories_model.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/search_widget.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/services_widget.dart';
import 'package:beatask_flutter/features/widgets/home_profile_header.dart';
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
    context.read<GetAllServicesCubit>().getServices();
    super.initState();
  }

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
    final List<ServiceCategoriesModel> categoryList =
        ServiceCategoriesModel.serviceList;
    return Column(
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
            return ServiceCategoriesCardWidget(
              image: categoryList[index].image,
              text: categoryList[index].text,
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
            return ServicesCardWidget(
              image: Assets.images.professional.image1.path,
              serviceNameText: "Home Care",
              descriptionText: "Top Home Services with experienced workers",
              price: "\$98",
              viewText: "View",
              onTap: () {
                navigationService.to(name: Routes.SERVICEDETAILSSCREEN);
              },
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
            return ProvidersCardWidget(
              image: Assets.images.professional.providersImage.path,
              providerName: "Andy Omena",
              ratingPoint: "4.6",
              totalRatingCount: "(20)",
              onTap: () {
                navigationService.to(name: Routes.PROVIDERINFO);
              },
              viewText: "View",
            );
          },
        ),
        const Gap(20),
      ],
    );
  }
}
