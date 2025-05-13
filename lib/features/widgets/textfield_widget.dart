import 'package:beatask_flutter/core/common/theme/border_radius.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:flutter/material.dart';

class TextFieldWidget extends StatelessWidget {
  final String hint;
  final IconData? icon;
  final Widget? postfixIcon;
  final bool? isObsecure;
  final int? maxlines;
  final TextInputType? keyboardType;
  final bool enabled;
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;
  final ValueChanged<String>? onChanged;
  const TextFieldWidget({
    super.key,
    required this.hint,
    this.icon,
    this.onChanged,
    this.validator,
    this.autovalidateMode,
    this.keyboardType,
    this.contentPadding,
    this.enabled = true,
    this.maxlines,
    this.isObsecure,
    this.controller,
    this.postfixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      autovalidateMode: autovalidateMode,
      cursorHeight: 18,
      cursorColor: Colors.black54,
      keyboardType: keyboardType,
      maxLines: maxlines ?? 1,
      obscureText: (maxlines ?? 1) > 1 ? false : isObsecure ?? false,
      controller: controller,
      style: Theme.of(context)
          .textTheme
          .bodySmall
          ?.copyWith(fontSize: 14.66, color: Color(0xff2A2A2A)),
      enabled: enabled,
      onChanged: onChanged,
      decoration: InputDecoration(
        prefixIcon: icon == null
            ? null
            : Icon(
                icon,
                size: 20,
                color: Color(0xff2A2A2A),
              ),
        suffixIcon: postfixIcon,
        hintText: hint,
        contentPadding: contentPadding,
        hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 15,
              color: Color(0xffB8B8B8),
            ),
        border: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xffB8B8B8),
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xffB8B8B8),
          ),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0xffB8B8B8),
          ), // Bottom border
        ),
      ),
    );
  }
}
