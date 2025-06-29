import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:flutter/material.dart';
//import 'package:get_started_boilerplate/core/common/constants/storage_keys.dart';
//import 'package:get_started_boilerplate/features/auth/data/models/user_model.dart';
import 'package:intl/intl.dart';

extension HexColor on Color {
  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  String toHex({bool leadingHashSign = true}) => '${leadingHashSign ? '#' : ''}'
      '${alpha.toRadixString(16).padLeft(2, '0')}'
      '${red.toRadixString(16).padLeft(2, '0')}'
      '${green.toRadixString(16).padLeft(2, '0')}'
      '${blue.toRadixString(16).padLeft(2, '0')}';
}

extension Convert on String {
  Future<String> imagePathToBase64String() async {
    Uint8List tempList = await File(this).readAsBytes();
    return "data:image/${split(".").last};base64,${base64Encode(tempList)}";
  }

  Color toColor() {
    final buffer = StringBuffer();
    if (length == 6 || length == 7) buffer.write('ff');
    buffer.write(replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  String toCapitalized() =>
      length > 0 ? '${this[0].toUpperCase()}${substring(1).toLowerCase()}' : '';
}

extension FormatCurrency on double {
  String formatCurrency(String locale) {
    final format = NumberFormat.currency(locale: locale, symbol: '');
    return '${format.currencySymbol}${format.format(this)}';
  }
}

extension AppThemeColors on ThemeData {
  ThemeColors get colors {
    return brightness == Brightness.dark ? ThemeColors.dark : ThemeColors.light;
  }
}

// extension WidgetModifiers on Widget {
//   Widget padding([EdgeInsetsGeometry value = const EdgeInsets.all(8)]) {
//     return Padding(
//       padding: value,
//       child: this,
//     );
//   }

//   Widget center() {
//     return Center(child: this);
//   }

//   Widget onTap({
//     required VoidCallback onTap,
//     BorderRadius? borderRadius,
//     Color rippleColor = Colors.transparent,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: borderRadius,
//       child: Material(
//         color: rippleColor,
//         borderRadius: borderRadius,
//         child: this,
//       ),
//     );
//   }
extension WidgetModifiers on Widget {
  Widget padding([EdgeInsetsGeometry value = const EdgeInsets.all(8)]) {
    return Padding(
      padding: value,
      child: this,
    );
  }

  Widget center() {
    return Center(child: this);
  }

  Widget onTap({
    VoidCallback? onTap, // <-- made nullable
    BorderRadius? borderRadius,
    Color rippleColor = Colors.transparent,
  }) {
    return InkWell(
      onTap: onTap, // <-- will handle null safely
      borderRadius: borderRadius,
      child: Material(
        color: rippleColor,
        borderRadius: borderRadius,
        child: this,
      ),
    );
  }

  Widget gradient({required List<Color> colors}) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: colors,
        tileMode: TileMode.mirror,
      ).createShader(bounds),
      child: this,
    );
  }
}

// Widget gradient({required List<Color> colors}) {
//   return ShaderMask(
//     shaderCallback: (bounds) => LinearGradient(
//       colors: colors,
//       tileMode: TileMode.mirror,
//     ).createShader(bounds),
//     child: this,
//   );
// }

// extension DateTimeFormatter on DateTime {
//   String formatTime() {
//     final localTime = toLocal(); // convert to device's local time zone
//     return DateFormat('HH:mm').format(localTime); // e.g., 20:45
//   }
// }

extension MediaQueryExtensions on BuildContext {
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;
  User? get user =>
      UserModel.fromJson(StorageService.getValue(StorageKeys.user)).user;
}

extension ChatDateFormatter on DateTime {
  String formatChatDate() {
    final now = DateTime.now();
    final localTime = toLocal();
    final difference = now.difference(localTime).inDays;

    if (localTime.day == now.day &&
        localTime.month == now.month &&
        localTime.year == now.year) {
      return 'Today';
    } else if (localTime.isAfter(
        DateTime(now.year, now.month, now.day).add(const Duration(days: 1)))) {
      return 'Tomorrow';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference < 7) {
      return DateFormat('EEEE').format(localTime); // Monday, Tuesday...
    } else {
      return DateFormat('dd MMM yyyy').format(localTime); // 25 May 2025
    }
  }

  String formatTime() {
    return DateFormat('HH:mm').format(toLocal()); // 24-hour format
  }
}

extension TimeAgoExtension on DateTime {
  String timeAgo() {
    final diff = DateTime.now().difference(this);
    if (diff.inDays >= 1) return '${diff.inDays} days ago';
    if (diff.inHours >= 1) return '${diff.inHours} hours ago';
    if (diff.inMinutes >= 1) return '${diff.inMinutes} minutes ago';
    return 'Just now';
  }
}

