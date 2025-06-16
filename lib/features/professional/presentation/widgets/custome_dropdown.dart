import 'package:flutter/material.dart';

class CustomeDropdown<T> extends StatelessWidget {
  final String? hintText;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final void Function(T?)? onChanged;

  const CustomeDropdown({
    super.key,
    required this.hintText,
    required this.items,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: value,
      onChanged: onChanged,
      items: items,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white, // Replace with PrimaryColors.whiteColor
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
              8), // Replace with your custom border radius
          borderSide: BorderSide(
              color: Colors.grey), // Replace with PrimaryColors.lightGray
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey),
        ),
        border: OutlineInputBorder(),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        hintText: hintText,
        hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.black, // Replace with PrimaryColors.darkBlack
            ),
      ),
      icon: const Icon(Icons.expand_more, color: Colors.grey),
    );
  }
}
