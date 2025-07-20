import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SeeAllCategories extends StatelessWidget {
  SeeAllCategories({super.key});
  final List<Map<String, String>> categoryList = [
    {
      'image': Assets.images.professional.home.seeAllCatHomeImprovement.path,
      'title': 'Home Improvement',
    },
    {
      'image': Assets.images.professional.home.seeAllCatCleaning.path,
      'title': 'Cleaning',
    },
    {
      'image': Assets.images.professional.home.seeAllCatIt.path,
      'title': 'IT & Graphic Design',
    },
    {
      'image': Assets.images.professional.home.seeAllCatWellness.path,
      'title': 'Wellness',
    },
    {
      'image': Assets.images.professional.home.seeAllCatPets.path,
      'title': 'Pet Care',
    },
    {
      'image': Assets.images.professional.home.seeAllCatPlumbing.path,
      'title': 'Plumbing',
    },
    {
      'image': Assets.images.professional.home.seeAllCatBusiness.path,
      'title': 'Business',
    },
    {
      'image': Assets.images.professional.home.seeAllCatLessons.path,
      'title': 'Lessons',
    },
    {
      'image': Assets.images.professional.home.seeAllCatEvents.path,
      'title': 'Events',
    },
    {
      'image': Assets.images.professional.home.seeAllCatLegal.path,
      'title': 'Legal',
    },
    {
      'image': Assets.images.professional.home.troubleshot.path,
      'title': 'Troubleshooting & Repair',
    },
    {
      'image': Assets.images.professional.home.seeAllCatPersonal.path,
      'title': 'Personal',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        backgrounColor: PrimaryColors.whiteColor,
        text: "Categories",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      backgroundColor: PrimaryColors.grayScaffoldColor,
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 10.0,
                right: 10.0,
              ),
              child: GridView.builder(
                itemCount: categoryList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 0,
                    crossAxisSpacing: 0,
                    childAspectRatio: 1),
                itemBuilder: (context, index) {
                  final item = categoryList[index];
                  return Padding(
                    padding:
                        const EdgeInsets.only(left: 5.0, right: 5.0, top: 10),
                    child: _card(
                      context: context,
                      image: item['image'] ?? '',
                      text: item['title'] ?? '',
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(
      {required BuildContext context,
      required String image,
      required String text}) {
    return Column(
      children: [
        ImageView(image),
        const Gap(10),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 14,
                color: PrimaryColors.darkPurple,
              ),
        ),
      ],
    );
  }
}
