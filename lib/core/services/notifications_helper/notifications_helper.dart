import 'package:another_flushbar/flushbar.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationsHelper {
  static final FlutterLocalNotificationsPlugin
      _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('ic_stat_eco');

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );
    await _flutterLocalNotificationsPlugin.initialize(settings);
  }

  static Future<void> showNotifications({
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails andriodDetails =
        AndroidNotificationDetails(
      'default_channel_id',
      'General',
      channelDescription: 'Used for all basic notifications',
      importance: Importance.max,
      priority: Priority.high,
      icon: 'ic_stat_eco',
    );
    const NotificationDetails platformDetails = NotificationDetails(
      android: andriodDetails,
    );
    await _flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      platformDetails,
    );
  }

  static void showInAppNotificationBanner({
    required String title,
    required String message,
  }) {
    final ctx = navigationService.navigationKey.currentContext;
    if (ctx == null) {
      return;
    }
    Flushbar(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      borderRadius: BorderRadius.circular(12),
      backgroundColor: PrimaryColors.darkGreenColor,
      flushbarPosition: FlushbarPosition.TOP,
      animationDuration: const Duration(milliseconds: 500),
      forwardAnimationCurve: Curves.easeOutBack,
      reverseAnimationCurve: Curves.easeInBack,
      icon: const Icon(Icons.notifications_active_rounded,
          color: Colors.white, size: 24),
      titleText: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      messageText: Text(
        message,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.white70,
        ),
      ),
      duration: const Duration(seconds: 10),
      boxShadows: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          offset: const Offset(0, 4),
          blurRadius: 8,
        ),
      ],
      isDismissible: true,
      mainButton: TextButton(
        onPressed: () {},
        child: const Text(
          'View',
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    ).show(ctx);
  }
}
