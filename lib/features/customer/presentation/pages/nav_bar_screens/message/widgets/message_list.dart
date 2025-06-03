import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/customer/messages/messages_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/customer/messages/messages_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class MessageList extends StatefulWidget {
  const MessageList({super.key});

  @override
  State<MessageList> createState() => _MessageListState();
}

class _MessageListState extends State<MessageList> with WidgetsBindingObserver {
  final ScrollController _scrollController = ScrollController();
  bool _isKeyboardVisible = false;
  int? selectedMessageIndex;
  String? lastShownDate;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
      _scrollController.addListener(_loadMoreMessages);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    final isKeyboardVisible =
        WidgetsBinding.instance.window.viewInsets.bottom > 0;
    if (isKeyboardVisible != _isKeyboardVisible) {
      _isKeyboardVisible = isKeyboardVisible;
      if (isKeyboardVisible) {
        _scrollToBottom();
      }
    }
  }

  void _loadMoreMessages() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      // Load older messages here if needed
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<MessagesCubit, MessagesState>(
        builder: (context, state) {
          if (state is MessagesLoadded) {
            final messages = state.message;
            if (messages.isEmpty) {
              return const Center(child: Text("No messages found."));
            }
            selectedMessageIndex = state.selectedMessageIndex;

            return ListView.builder(
              controller: _scrollController,
              reverse: true,
              itemCount: messages.length,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemBuilder: (_, i) {
                final reversedIndex = messages.length - 1 - i;
                final message = messages[reversedIndex];
                final senderId = "6822d4c603f7816db9f84961";
                final isSentByMe = message.sender == senderId;
                final isSelected = selectedMessageIndex == reversedIndex;

                final showDateHeader = () {
                  if (reversedIndex == 0) return true;

                  final currentMessageDate = message.timestamp!;
                  final previousMessageDate =
                      messages[reversedIndex - 1].timestamp!;
                  return currentMessageDate.day != previousMessageDate.day ||
                      currentMessageDate.month != previousMessageDate.month ||
                      currentMessageDate.year != previousMessageDate.year;
                }();

                final dateHeaderWidget = showDateHeader
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 4, horizontal: 20),
                            decoration: BoxDecoration(
                              color: PrimaryColors.whiteColor,
                              border: Border.all(
                                  color: PrimaryColors.darkGreenColor),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              message.timestamp!.formatChatDate(),
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.black87),
                            ),
                          ),
                        ),
                      )
                    : const SizedBox.shrink();

                final messageBubble = Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  constraints: BoxConstraints(maxWidth: context.width - 90),
                  decoration: BoxDecoration(
                    color: isSentByMe
                        ? PrimaryColors.whiteColor
                        : PrimaryColors.navBarTextColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(isSentByMe ? 33 : 0),
                      topRight: Radius.circular(isSentByMe ? 0 : 33),
                      bottomLeft: const Radius.circular(33),
                      bottomRight: const Radius.circular(33),
                    ),
                  ),
                  child: Text(
                    message.text,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: PrimaryColors.charcoalGray,
                        ),
                  ),
                );

                final timeWidget = isSelected
                    ? Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          message.timestamp!.formatTime(),
                          style:
                              TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                      )
                    : const SizedBox.shrink();

                return GestureDetector(
                  onTap: () {
                    final cubit = context.read<MessagesCubit>();
                    final currentState = cubit.state;
                    if (currentState is MessagesLoadded) {
                      final isCurrentlySelected =
                          currentState.selectedMessageIndex == reversedIndex;
                      cubit.selectMessage(
                          isCurrentlySelected ? null : reversedIndex);
                    }
                  },
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Column(
                      crossAxisAlignment: isSentByMe
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                      children: [
                        dateHeaderWidget,
                        Row(
                          children: isSentByMe
                              ? [const Spacer(), messageBubble]
                              : [messageBubble, const Spacer()],
                        ),
                        timeWidget,
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is MessageSendFailure) {
            return const Center(child: Text("Failed to load messages"));
          } else {
            return const Center(
              child: CircularProgressIndicator(color: Colors.brown),
            );
          }
        },
      ),
    );
  }
}
