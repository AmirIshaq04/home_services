import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MessageList extends StatefulWidget {
  const MessageList({super.key});

  @override
  State<MessageList> createState() => _MessageListState();
}

class _MessageListState extends State<MessageList> with WidgetsBindingObserver {
  final ScrollController _scrollController = ScrollController();
  final bool _isKeyboardVisible = false;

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
      if (isKeyboardVisible) {
        _scrollToBottom();
      }
    }
  }

  void _loadMoreMessages() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      // Simulate fetching older messages
      // setState(() {
      //   final newMessages = List.generate(10, (index) => "old message ${_messages.length + index + 1}");
      //   _messages.insertAll(0, newMessages);
      // });
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ListView.builder(
              reverse: true,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (_, i) {
                return i % 2 == 0
                    ? Row(
                        children: [
                          const Spacer(),
                          Container(
                            margin:
                                const EdgeInsets.only(bottom: 30, right: 26),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            constraints: BoxConstraints(
                              maxWidth: context.width - 90,
                            ),
                            decoration: BoxDecoration(
                                color: PrimaryColors.whiteColor,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(33),
                                  bottomLeft: Radius.circular(33),
                                  bottomRight: Radius.circular(33),
                                )),
                            child: Text(
                              "message $i",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: PrimaryColors.charcoalGray,
                                  ),
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 30, left: 26),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            constraints: BoxConstraints(
                              maxWidth: context.width - 90,
                            ),
                            decoration: BoxDecoration(
                                color: PrimaryColors.navBarTextColor,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(33),
                                  bottomLeft: Radius.circular(33),
                                  bottomRight: Radius.circular(33),
                                )),
                            child: Text(
                              "message  sivuwhq0jg209fh109jf103jf09f9023f092h0f9j2hv092jv2h-v0j20hv0wv0whfv-02f0233f2-90h120u-fr2i0fghjqw-fi09h $i",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: PrimaryColors.charcoalGray,
                                  ),
                            ),
                          ),
                          const Spacer(),
                        ],
                      );
              },
              itemCount: 50,
            ),
            SizedBox(
              height: WidgetsBinding.instance.window.viewInsets.bottom > 0.0
                  ? 0
                  : 0,
            ),
          ],
        ),
      ),
    );
  }
}
