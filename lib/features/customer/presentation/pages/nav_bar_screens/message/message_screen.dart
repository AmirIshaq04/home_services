import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/features/customer/data/datasources/chat_message_data_sorce.dart';
import 'package:beatask_flutter/features/customer/data/models/Message_model.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/customer/messages/messages_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/message/widgets/message_list.dart';
import 'package:beatask_flutter/features/widgets/send_message_button.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:beatask_flutter/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  final TextEditingController messageController = TextEditingController();

  late final MessagesCubit _messagesCubit;
  final String senderId = "6822d4c603f7816db9f84961";
  final String receiverId = "6829c649129114a6c18e6e3d";

  @override
  void initState() {
    super.initState();
    _messagesCubit = context.read<MessagesCubit>();
    _messagesCubit.streamMessages();
    _messagesCubit.loadMessages(senderId, receiverId);
    _messagesCubit.messagesSocketsDataSource.connect(); // ✅ Connect socket
  }

  @override
  void dispose() {
    _messagesCubit.messagesSocketsDataSource
        .disConnect(); // disconnect on dispose
    messageController.dispose();
    super.dispose();
  }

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
              onSendTap: () {
                // if (messageController.text.isNotEmpty) {
                //   final msg = {
                //     "text": messageController.text,
                //     "sender": "6822d4c603f7816db9f84961",
                //     "receiver": "6829c649129114a6c18e6e3d",
                //     // "timestamp": DateTime.now().toIso8601String(),
                //   };
                //   print("Sending message: $msg"); // 👈 LOG IT HERE
                //   _messagesCubit.messagesSocketsDataSource.sendMessage(msg);
                //   messageController.clear();
                // }
                final text = messageController.text.trim();
                if (text.isNotEmpty) {
                  final message = MessageModel(
                    sender: senderId,
                    receiver: receiverId,
                    text: text,
                    timestamp: DateTime.now(),
                  );
                  context.read<MessagesCubit>().sendMessage(message);
                  messageController.clear();
                }
              },
            )
          ],
        ),
      ),
    );
  }
}
