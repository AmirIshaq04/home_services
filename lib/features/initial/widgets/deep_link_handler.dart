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

    // Handle app launched via a deep link
    _handleInitialUri();

    // Listen to incoming links while app is running
    _sub = _appLinks.uriLinkStream.listen((Uri uri) {
      _handleDeepLink(uri);
    }, onError: (err) {
      debugPrint('Error in deep link stream: $err');
    });
  }

  Future<void> _handleInitialUri() async {
    try {
      final initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        debugPrint('🚀 Initial deep link received on app start: $initialUri');
        _handleDeepLink(initialUri);
      }
    } catch (e) {
      debugPrint('Failed to get initial deep link: $e');
    }
  }

  void _handleDeepLink(Uri uri) async {
    debugPrint('🔗 Received deep link URI: $uri');
    debugPrint('🧩 Path segments: ${uri.pathSegments}');
    if (uri.pathSegments.length == 2 &&
        uri.pathSegments[0] == 'reset-password') {
      final token = uri.pathSegments[1];

      debugPrint('✅ Extracted token from deep link: $token');
      if (token.isNotEmpty) {
        await _storage.write(StorageKeys.token, token);
        debugPrint('💾 Token saved to storage: $token');
        navigationService.to(
          name: Routes.RESETPASSWORDSCREEN,
          arguments: {'token': token},
        );
      }
    } else {
      debugPrint('⚠️ Deep link URI did not match expected format.');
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
