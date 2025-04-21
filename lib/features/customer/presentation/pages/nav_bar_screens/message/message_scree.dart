import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/message/widgets/message_list.dart';
import 'package:beatask_flutter/features/widgets/send_message_button.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class MessageScreen extends StatelessWidget {
  MessageScreen({super.key});
  final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColors.grayScaffoldColor,
      appBar: AppBar(
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.0),
          child: Container(
            color: PrimaryColors.lightGray,
            height: 1.0,
          ),
        ),
        leadingWidth: context.width * 0.3,
        surfaceTintColor: PrimaryColors.grayScaffoldColor,
        backgroundColor: PrimaryColors.grayScaffoldColor,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Row(
            children: [
              Icon(
                Icons.chevron_left,
                color: Color(0xffB8B8B8),
              ),
              const Gap(20),
              ImageView(
                Assets.images.messages.messagerProfile.path,
                height: context.height * 0.05,
              )
            ],
          ),
        ),
        centerTitle: true,
        title: Text(
          "Ronin jonson",
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 18,
                color: Color(0xff181818),
              ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: Icon(
              Icons.more_vert,
              color: PrimaryColors.darkBlack,
            ),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Gap(20),
            MessageList(),
            SendMessageWidget(
              hint: "Type your message",
              controller: messageController,
              margin: EdgeInsets.all(8),
            )
          ],
        ),
      ),
    );
  }
}
