import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/order_status_button.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/get_services/get_services_cubit.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ServiceListing extends StatefulWidget {
  const ServiceListing({super.key});

  @override
  State<ServiceListing> createState() => _ServiceListingState();
}

class _ServiceListingState extends State<ServiceListing> {
  @override
  void initState() {
    context.read<GetServicesCubit>().getServices();
    super.initState();
  }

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
        text: "Service Listing",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      bottomNavigationBar: Container(
        height: context.height * 0.10,
        decoration: BoxDecoration(
          color: PrimaryColors.whiteColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              offset: Offset(0, -3),
              blurRadius: 6,
            ),
          ],
        ),
        child: BottomAppBar(
          color: PrimaryColors.whiteColor,
          child: Row(
            children: [
              Expanded(
                child: OrderStatusButton(
                  onTap: () {
                    navigationService.to(name: Routes.NEWSERVICE);
                  },
                  borderColor: PrimaryColors.lightGray,
                  textStyle: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontSize: 16, color: PrimaryColors.whiteColor),
                  height: context.height * 0.08,
                  buttonColor: PrimaryColors.darkGreenColor,
                  text: "Create Now",
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(10),
          Text(
            "Listed Services",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 20,
                  color: PrimaryColors.darkBlack,
                ),
          ),
          Gap(15),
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
                    child: ImageView(
                      Assets.images.professional.image1.path,
                    ),
                  ),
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
                      const Gap(10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Gap(5),
                              Text(
                                "\$98",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      fontSize: 18,
                                      color: PrimaryColors.darkGreenColor,
                                    ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 230, 236, 237),
                                  borderRadius:
                                      AppBorderRadius.BORDER_RADIUS_12,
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
