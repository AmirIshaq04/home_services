// import 'package:another_flushbar/flushbar.dart';
// import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
// import 'package:beatask_flutter/core/services/navigation/navigation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationsHelper {
//   static final FlutterLocalNotificationsPlugin
//       _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

//   static Future<void> initialize() async {
//     const AndroidInitializationSettings androidSettings =
//         AndroidInitializationSettings('ic_stat_eco');

//     const InitializationSettings settings = InitializationSettings(
//       android: androidSettings,
//     );
//     await _flutterLocalNotificationsPlugin.initialize(settings);
//   }

//   static Future<void> showNotifications({
//     required String title,
//     required String body,
//   }) async {
//     const AndroidNotificationDetails andriodDetails =
//         AndroidNotificationDetails(
//       'default_channel_id',
//       'General',
//       channelDescription: 'Used for all basic notifications',
//       importance: Importance.max,
//       priority: Priority.high,
//       icon: 'ic_stat_eco',
//     );
//     const NotificationDetails platformDetails = NotificationDetails(
//       android: andriodDetails,
//     );
//     await _flutterLocalNotificationsPlugin.show(
//       DateTime.now().millisecondsSinceEpoch ~/ 1000,
//       title,
//       body,
//       platformDetails,
//     );
//   }

//   static void showInAppNotificationBanner({
//     required String title,
//     required String message,
//   }) {
//     final ctx = navigationService.navigationKey.currentContext;
//     if (ctx == null) {
//       return;
//     }
//     Flushbar(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       borderRadius: BorderRadius.circular(12),
//       backgroundColor: PrimaryColors.darkGreenColor,
//       flushbarPosition: FlushbarPosition.TOP,
//       animationDuration: const Duration(milliseconds: 500),
//       forwardAnimationCurve: Curves.easeOutBack,
//       reverseAnimationCurve: Curves.easeInBack,
//       icon: const Icon(Icons.notifications_active_rounded,
//           color: Colors.white, size: 24),
//       titleText: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 14,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       ),
//       messageText: Text(
//         message,
//         style: const TextStyle(
//           fontSize: 12,
//           color: Colors.white70,
//         ),
//       ),
//       duration: const Duration(seconds: 10),
//       boxShadows: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.2),
//           offset: const Offset(0, 4),
//           blurRadius: 8,
//         ),
//       ],
//       isDismissible: true,
//       mainButton: TextButton(
//         onPressed: () {},
//         child: const Text(
//           'View',
//           style: TextStyle(color: Colors.white, fontSize: 12),
//         ),
//       ),
//     ).show(ctx);
//   }
// }

import 'dart:io';
import 'package:another_flushbar/flushbar.dart';
import 'package:beatask_flutter/core/common/theme/primary_colors.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationsHelper {
  static final Dio _dio = Dio();

  static Future<void> initialize({required String userId}) async {
    await _initFirebaseMessaging(userId);
  }

  static Future<void> _initFirebaseMessaging(String userId) async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission (iOS only)
    if (Platform.isIOS) {
      await messaging.requestPermission();
    }

    // Get and send FCM token
    final token = await messaging.getToken();
    if (token != null) {
      print("FCM Token: $token");
      await _sendFcmTokenToBackend(userId, token);
    }

    // Listen to token refresh
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      print("Token refreshed: $newToken");
      _sendFcmTokenToBackend(userId, newToken);
    });

    // Foreground message handler
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      if (notification != null) {
        showInAppNotificationBanner(
          title: notification.title ?? '',
          message: notification.body ?? '',
        );
      }
    });

    // Notification tap handler (when app is opened from background)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("Notification tapped: ${message.data}");
      // TODO: Handle navigation or data here
    });
  }

  static Future<void> _sendFcmTokenToBackend(
      String userId, String token) async {
    const url = "https://47fe19346148.ngrok-free.app/api/user/save-fcm-token";
    try {
      final response = await _dio.post(
        url,
        data: {
          "userId": userId,
          "fcmToken": token,
        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );
      print("FCM Token sent: ${response.data}");
    } on DioException catch (e) {
      print("Failed to send FCM token: ${e.message}");
    }
  }

  static void showInAppNotificationBanner({
    required String title,
    required String message,
  }) {
    final ctx = navigationService.navigationKey.currentContext;
    if (ctx == null) return;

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
        onPressed: () {}, // TODO: Navigate somewhere if needed
        child: const Text(
          'View',
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    ).show(ctx);
  }
}
