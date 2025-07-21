import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/utils/extensions.dart';
import 'package:beatask_flutter/core/widgets/custom_image_view.dart';
import 'package:beatask_flutter/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SendMessageWidget extends StatefulWidget {
  final String hint;
  final EdgeInsetsGeometry? margin;
  final TextEditingController? controller;
  final VoidCallback? onSendTap;
  const SendMessageWidget({
    super.key,
    this.margin,
    required this.hint,
    this.controller,
    this.onSendTap,
  });

  @override
  State<SendMessageWidget> createState() => _SendMessageWidgetState();
}

late TextEditingController _controller;
bool _isTextEntered = false;

class _SendMessageWidgetState extends State<SendMessageWidget> {
  @override
  void initState() {
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(() {
      final hasText = _controller.text.trim().isNotEmpty;
      if (hasText != _isTextEntered) {
        setState(() {
          _isTextEntered = hasText;
        });
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: context.height * 0.06,
            child: TextField(
              style: TextStyle(color: PrimaryColors.darkBlack),
              cursorHeight: 18,
              cursorColor: PrimaryColors.lightBlack,
              controller: _controller,
              //widget.controller,
              decoration: InputDecoration(
                hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: PrimaryColors.darkBlack,
                    ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                  borderSide: BorderSide(
                    color: PrimaryColors.lightGray,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: AppBorderRadius.BORDER_RADIUS_22,
                  borderSide: BorderSide(
                    color: PrimaryColors.lightGray,
                  ),
                ),
                hintText: widget.hint,
                contentPadding: EdgeInsets.only(bottom: 8.0, left: 15.0),
              ),
            ),
          ),
        ),
        // GestureDetector(
        //   onTap: onSendTap,
        //   child: Container(
        //     decoration: BoxDecoration(
        //       borderRadius: AppBorderRadius.BORDER_RADIUS_22,
        //       border: Border.all(
        //         color: PrimaryColors.lightGray,
        //       ),
        //     ),
        //     child: Padding(
        //       padding: const EdgeInsets.all(8.0),
        //       child: Icon(
        //         Icons.send,
        //         color: PrimaryColors.blue50,
        //       ),
        //     ),
        //   ),
        // ),
        Gap(10),
        GestureDetector(
          onTap: _isTextEntered ? widget.onSendTap : null,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: AppBorderRadius.BORDER_RADIUS_22,
              border: Border.all(
                color: PrimaryColors.lightGray,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: _isTextEntered
                  ? Icon(
                      Icons.send,
                      size: 18,
                      color: PrimaryColors.darkGreenColor,
                    )
                  : ImageView(
                      Assets.images.messages.mice.path,
                      height: context.height * 0.03,
                    ),
            ),
          ),
        ),
        Gap(10),
        Container(
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.BORDER_RADIUS_22,
            border: Border.all(
              color: PrimaryColors.lightGray,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ImageView(
              Assets.images.messages.attachment.path,
              height: context.height * 0.03,
            ),
          ),
        ),
      ],
    ).padding(
      EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
    );
  }
}
