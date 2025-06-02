// import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
// import 'package:beatask_flutter/core/utils/extensions.dart';
// import 'package:beatask_flutter/features/customer/presentation/bloc/customer/messages/messages_cubit.dart';
// import 'package:beatask_flutter/features/customer/presentation/bloc/customer/messages/messages_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class MessageList extends StatefulWidget {
//   const MessageList({super.key});

//   @override
//   State<MessageList> createState() => _MessageListState();
// }

// class _MessageListState extends State<MessageList> with WidgetsBindingObserver {
//   final ScrollController _scrollController = ScrollController();
//   final bool _isKeyboardVisible = false;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _scrollToBottom();
//       _scrollController.addListener(_loadMoreMessages);
//     });
//   }

//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   void didChangeMetrics() {
//     super.didChangeMetrics();
//     final isKeyboardVisible =
//         WidgetsBinding.instance.window.viewInsets.bottom > 0;
//     if (isKeyboardVisible != _isKeyboardVisible) {
//       if (isKeyboardVisible) {
//         _scrollToBottom();
//       }
//     }
//   }

//   void _loadMoreMessages() {
//     if (_scrollController.position.pixels ==
//         _scrollController.position.maxScrollExtent) {
//       // Simulate fetching older messages
//       // setState(() {
//       //   final newMessages = List.generate(10, (index) => "old message ${_messages.length + index + 1}");
//       //   _messages.insertAll(0, newMessages);
//       // });
//     }
//   }

//   void _scrollToBottom() {
//     if (_scrollController.hasClients) {
//       _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: SingleChildScrollView(
//         controller: _scrollController,
//         child: BlocBuilder<MessagesCubit, MessagesState>(
//           builder: (context, state) {
//             if (state is MessagesLoadded) {
//               final messages = state.message;
//               return Column(
//                 mainAxisSize: MainAxisSize.min,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   ListView.builder(
//                     // reverse: true,
//                     shrinkWrap: true,
//                     itemCount: messages.length,
//                     physics: const NeverScrollableScrollPhysics(),
//                     itemBuilder: (_, i) {
//                       final message = messages[i];
//                       final senderId =
//                           "6822d4c603f7816db9f84961"; // or inject it properly
//                       final isSentByMe = message.sender == senderId;

//                       return isSentByMe
//                           ? Row(
//                               children: [
//                                 const Spacer(),
//                                 Container(
//                                   margin: const EdgeInsets.only(
//                                       bottom: 30, right: 26),
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 14, vertical: 10),
//                                   constraints: BoxConstraints(
//                                     maxWidth: context.width - 90,
//                                   ),
//                                   decoration: BoxDecoration(
//                                       color: PrimaryColors.whiteColor,
//                                       borderRadius: const BorderRadius.only(
//                                         topLeft: Radius.circular(33),
//                                         bottomLeft: Radius.circular(33),
//                                         bottomRight: Radius.circular(33),
//                                       )),
//                                   child: Text(
//                                     message.text,
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodySmall
//                                         ?.copyWith(
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w500,
//                                           color: PrimaryColors.charcoalGray,
//                                         ),
//                                   ),
//                                 ),
//                               ],
//                             )
//                           : Row(
//                               children: [
//                                 Container(
//                                   margin: const EdgeInsets.only(
//                                       bottom: 30, left: 26),
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 14, vertical: 10),
//                                   constraints: BoxConstraints(
//                                     maxWidth: context.width - 90,
//                                   ),
//                                   decoration: BoxDecoration(
//                                       color: PrimaryColors.navBarTextColor,
//                                       borderRadius: const BorderRadius.only(
//                                         topRight: Radius.circular(33),
//                                         bottomLeft: Radius.circular(33),
//                                         bottomRight: Radius.circular(33),
//                                       )),
//                                   child: Text(
//                                     message.text,
//                                     style: Theme.of(context)
//                                         .textTheme
//                                         .bodySmall
//                                         ?.copyWith(
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.w500,
//                                           color: PrimaryColors.charcoalGray,
//                                         ),
//                                   ),
//                                 ),
//                                 const Spacer(),
//                               ],
//                             );
//                     },
//                   ),
//                   SizedBox(
//                     height:
//                         WidgetsBinding.instance.window.viewInsets.bottom > 0.0
//                             ? 0
//                             : 0,
//                   ),
//                 ],
//               );
//             } else if (state is MessagesLoadded && state.message.isEmpty) {
//               return const Center(child: Text("No messages found."));
//             } else if (state is MessageSendFailure) {
//               return const Center(child: Text("Failed to load messages"));
//             } else {
//               return const Center(child: CircularProgressIndicator());
//             }
//           },
//         ),
//       ),
//     );
//   }
// }

import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/customer/messages/messages_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/customer/messages/messages_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MessageList extends StatefulWidget {
  const MessageList({super.key});

  @override
  State<MessageList> createState() => _MessageListState();
}

class _MessageListState extends State<MessageList> with WidgetsBindingObserver {
  final ScrollController _scrollController = ScrollController();
  bool _isKeyboardVisible = false;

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
      _scrollController
          .jumpTo(0); // Scroll to top in reversed list = bottom visually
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

            return ListView.builder(
              controller: _scrollController,
              reverse: true,
              itemCount: messages.length,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemBuilder: (_, i) {
                // Because reversed list, access messages from end to start
                final message = messages[messages.length - 1 - i];
                final senderId =
                    "6822d4c603f7816db9f84961"; // Inject properly if needed
                final isSentByMe = message.sender == senderId;

                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: isSentByMe
                      ? Row(
                          children: [
                            const Spacer(),
                            Container(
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
                                ),
                              ),
                              child: Text(
                                message.text,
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
                                ),
                              ),
                              child: Text(
                                message.text,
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
                        ),
                );
              },
            );
          } else if (state is MessageSendFailure) {
            return const Center(child: Text("Failed to load messages"));
          } else {
            return const Center(
                child: CircularProgressIndicator(
              color: Colors.brown,
            ));
          }
        },
      ),
    );
  }
}

