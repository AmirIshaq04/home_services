import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/widgets/tile_widget.dart';
import 'package:beatask_flutter/features/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LaguagesScreen extends StatelessWidget {
  const LaguagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        text: "Change Language",
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 18,
              color: Color(0xff181818),
            ),
      ),
      backgroundColor: PrimaryColors.whiteColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(20),
          Text(
            "Current Language",
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontSize: 18, color: PrimaryColors.darkGreenColor),
          ),
          const Gap(10),
          _listTile(context: context, text: "English"),
          const Gap(20),
          Text(
            "Select Language",
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontSize: 18, color: PrimaryColors.darkGreenColor),
          ),
          const Gap(10),
          _listTile(context: context, text: "Arabic"),
          const Gap(10),
          _listTile(context: context, text: "Spanish"),
        ],
      ).padding(
        EdgeInsets.only(left: 21.0, right: 18.0),
      ),
    );
  }

  Widget _listTile({
    required BuildContext context,
    required String text,
  }) {
    return Column(
      children: [
        ListTile(
          title: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 16,
                  color: PrimaryColors.profileTileColor,
                ),
          ),
          trailing: Icon(
            Icons.chevron_right,
            size: 18,
            color: PrimaryColors.fullBlack,
          ),
        ),
        // const Gap(10),
        Divider(
          color: PrimaryColors.lightGray,
        )
      ],
    );
  }
}
