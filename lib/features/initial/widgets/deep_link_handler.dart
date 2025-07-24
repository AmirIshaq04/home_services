import 'dart:async';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:flutter/material.dart';
import 'package:app_links/app_links.dart';
import 'package:get_storage/get_storage.dart';
import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';

class DeepLinkHandler extends StatefulWidget {
  final Widget child;

  const DeepLinkHandler({super.key, required this.child});

  @override
  State<DeepLinkHandler> createState() => _DeepLinkHandlerState();
}

class _DeepLinkHandlerState extends State<DeepLinkHandler> {
  late final AppLinks _appLinks;
  late final StreamSubscription<Uri> _sub;
  final _storage = GetStorage();
  @override
  void initState() {
    super.initState();
    _appLinks = AppLinks();

    // Listen to incoming links (when app is in background or foreground)
    _sub = _appLinks.uriLinkStream.listen((Uri uri) {
      debugPrint('Stream received deep link URI: $uri');
      _handleDeepLink(uri);
    }, onError: (err) {
      debugPrint('Error in deep link stream: $err');
    });

    // Handle deep link when app is launched via link (cold start)
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      debugPrint('Checking initial deep link...');
      try {
        final uri = await _appLinks.getInitialLink();
        debugPrint('initialUri: $uri');
        if (uri != null) {
          _handleDeepLink(uri);
        }
      } catch (e) {
        debugPrint(' Failed to get initial deep link: $e');
      }
    });
  }

  // void _handleDeepLink(Uri uri) async {
  //   debugPrint(
  //       '🕵️‍♂️ [_handleDeepLink] called at ${DateTime.now()} with URI: $uri');
  //   debugPrint('🧩 Path segments: ${uri.pathSegments}');

  //   if (uri.pathSegments.length == 2 &&
  //       uri.pathSegments[0] == 'reset-password') {
  //     final token = uri.pathSegments[1];
  //     debugPrint('✅ Extracted token: $token');

  //     if (token.isNotEmpty) {
  //       await _storage.write(StorageKeys.token, token);
  //       debugPrint('💾 Token saved: $token');
  //       WidgetsBinding.instance.addPostFrameCallback((_) {
  //         debugPrint('➡️ Navigating to ResetPasswordScreen with token');
  //         navigationService.to(
  //           name: Routes.RESETPASSWORDSCREEN,
  //           arguments: {'token': token},
  //         );
  //       });
  //     }
  //   } else {
  //     debugPrint('⚠️ Deep link URI did not match expected format.');
  //   }
  // }
  void _handleDeepLink(Uri uri) async {
    debugPrint('[_handleDeepLink] URI: $uri');
    debugPrint(' Scheme: ${uri.scheme}, Host: ${uri.host}, Path: ${uri.path}');

    if (uri.pathSegments.length == 2 &&
        uri.pathSegments[0] == 'reset-password') {
      final token = uri.pathSegments[1];
      if (token.isNotEmpty) {
        await _storage.write(StorageKeys.token, token);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          navigationService.to(
            name: Routes.RESETPASSWORDSCREEN,
            arguments: {'token': token},
          );
        });
      }
    } else if (uri.scheme == 'https' && uri.path == '/success') {
      debugPrint('Stripe onboarding success via HTTPS!');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        navigationService.to(name: Routes.STRIPEVERIFICATIONSUCCESS);
      });
    } else if (uri.scheme == 'https' && uri.path == '/reauth') {
      debugPrint('Stripe onboarding reauth/failure via HTTPS');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        navigationService.to(name: Routes.PROVIDERSTRIPEVERIFICATION);
      });
    } else {
      debugPrint('Deep link did not match any known pattern.');
    }
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
