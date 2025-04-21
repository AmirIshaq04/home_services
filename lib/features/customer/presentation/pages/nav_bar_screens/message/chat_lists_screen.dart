import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/message/widgets/chat_list.dart';
import 'package:beatask_flutter/features/professional/presentation/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ChatListsScreen extends StatelessWidget {
  const ChatListsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      body: SafeArea(
        child: Column(
          children: [
            const Gap(25),
            SearchWidget(
              icon: Icons.search,
              readOnly: false,
              hintText: "Serach Messages",
            ).padding(
              EdgeInsets.symmetric(
                horizontal: 21.0,
                vertical: 0,
              ),
            ),
            const Gap(13),
            Divider(
              color: PrimaryColors.lightGray,
            ),
            const Gap(25),
            Expanded(
              child: ChatList(),
            ),
          ],
        ),
      ),
    );
  }
}
