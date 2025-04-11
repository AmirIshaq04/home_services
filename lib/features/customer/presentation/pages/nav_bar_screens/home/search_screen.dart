import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});
  final TextEditingController serachController = TextEditingController();
  final List<String> allSuggestions = [
    "Home Care",
    "Home Services",
    "Home Design",
    "Home Cleaning",
    "Business Management",
    "IT Services",
    "Wellness",
    "Pet Care",
    "Event Management",
    "Troubleshooting & Repairing",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.whiteColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(20),
            SearchWidget(
              icon: Icons.chevron_left,
              readOnly: false,
              controller: serachController,
              onTap: () {
                // Navigator.pop(context);
                //navigationService.to(name: Routes.SEARCHSCREEN);
              },
              hintText: "Serach for services",
            ),
            const Gap(15),
            Text(
              "Search Results",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 20,
                    color: PrimaryColors.darkBlack,
                  ),
            ),
            const Gap(15),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: allSuggestions.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final selectedText = allSuggestions[index];
                  return ListTile(
                    minVerticalPadding: 0,
                    visualDensity: VisualDensity.compact,
                    contentPadding: EdgeInsets.only(left: 10.0),
                    onTap: () {
                      navigationService.to(
                        name: Routes.SEARCHRESULTSSCREEN,
                        arguments: {"selectedText": selectedText},
                      );
                    },
                    title: Text(
                      allSuggestions[index],
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 16,
                            color: PrimaryColors.darkBlack,
                          ),
                    ),
                  );
                },
              ),
            )
          ],
        ).padding(
          EdgeInsets.symmetric(vertical: 0, horizontal: 15.0),
        ),
      ),
    );
  }
}
