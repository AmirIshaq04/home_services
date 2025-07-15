import 'dart:async';
import 'package:beatask_flutter/core/services/notifications_helper/notifications_helper.dart';
import 'package:beatask_flutter/features/notifications/data/datasources/notifications_datasource.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/receive/receive_notifications_cubit.dart';
import 'package:beatask_flutter/injection_container.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get_storage/get_storage.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../services/log/log.dart';
import 'lifecycle_handler.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_core/firebase_core.dart';

class Initializer {
  static const initializerTag = 'Initialization';

  init(VoidCallback runApp) {
    ErrorWidget.builder = (errorDetails) {
      return Container();
    };

    runZonedGuarded(() async {
      WidgetsFlutterBinding.ensureInitialized();
      await EasyLocalization.ensureInitialized();
      await dotenv.load();
      await InAppPurchase.instance.isAvailable();
      Stripe.publishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY'] ?? '';
      await Stripe.instance.applySettings();
      FlutterError.onError = (details) {
        FlutterError.dumpErrorToConsole(details);
        kLog(details.stack.toString(),
            logStatus: LogStatus.ERROR, tag: initializerTag);
      };
      await _initServices();
      final userId = "685906991d26d5bd7157c34f";
      sl<NotificationsDatasource>().connect(userId: userId);
      sl<ReceiveNotificationsCubit>().startListening();
      runApp();
    }, (error, stack) {
      kLog('runZonedGuarded: ${error.toString()}',
          logStatus: LogStatus.ERROR, tag: initializerTag);
    });
  }

  static Future<void> _initServices() async {
    try {
      _initDependencies();
      await _initStorage();
      _initScreenPreference();
      WidgetsBinding.instance.addObserver(Handler());
      await Firebase.initializeApp();
      await NotificationsHelper.initialize(userId: "685906991d26d5bd7157c34f");
      await _requestNotificationPermission();
    } catch (err) {
      rethrow;
    }
  }

  static Future<void> _initStorage() async {
    await GetStorage.init();
  }

  static Future<void> _initDependencies() async {
    await initializeDependencies();
  }

  static void _initScreenPreference() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  static Future<void> _requestNotificationPermission() async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        final status = await Permission.notification.request();
        if (status != PermissionStatus.granted) {
          print("Notification permission not granted");
        }
      }
    }
  }
}
