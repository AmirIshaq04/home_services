import 'package:beatask_flutter/core/common/strings/strings.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:flutter/cupertino.dart';


class Handler extends WidgetsBindingObserver {
  static const handlerTag = 'Handler';

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      kLog("${Strings.appName} resumed",
          tag: handlerTag, logStatus: LogStatus.INFO);
    }
    if (state == AppLifecycleState.inactive) {
      kLog("${Strings.appName} inactive",
          tag: handlerTag, logStatus: LogStatus.INFO);
      kLog("App ");
    }
    if (state == AppLifecycleState.paused) {
      kLog("${Strings.appName} paused",
          tag: handlerTag, logStatus: LogStatus.INFO);
    }
    if (state == AppLifecycleState.detached) {
      kLog("${Strings.appName} detached",
          tag: handlerTag, logStatus: LogStatus.INFO);
    }
  }
}
