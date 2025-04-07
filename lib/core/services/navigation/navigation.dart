import 'package:flutter/material.dart';

import '../log/log.dart';

final NavigationService navigationService = NavigationService.get();

class NavigationService {
  final GlobalKey<NavigatorState> _navigationKey = GlobalKey<NavigatorState>();
  NavigationService._();

  static NavigationService? _instance;
  static NavigationService get() => _instance ?? NavigationService._();

  GlobalKey<NavigatorState> get navigationKey => _navigationKey;
  BuildContext get context => navigationKey.currentState!.context;

  push({required Widget page}) {
    if (_navigationKey.currentState != null) {
      return Navigator.push(
        _navigationKey.currentState!.context,
        MaterialPageRoute(
          builder: (_) => page,
        ),
      );
    } else {
      kLog("No Navigation State found!", logStatus: LogStatus.ERROR);
    }
  }

  to({required String name, Object? arguments}) {
    if (_navigationKey.currentState != null) {
      Navigator.pushNamed(_navigationKey.currentState!.context, name,
          arguments: arguments);
    } else {
      kLog("No Navigation State found!", logStatus: LogStatus.ERROR);
    }
  }

  back() {
    if (_navigationKey.currentState != null) {
      Navigator.pop(_navigationKey.currentState!.context);
    } else {
      kLog("No Navigation State found!", logStatus: LogStatus.ERROR);
    }
  }

  clearStack() {
    if (_navigationKey.currentState != null) {
      Navigator.popUntil(
          _navigationKey.currentState!.context, (route) => route.isFirst);
    } else {
      kLog("No Navigation State found!", logStatus: LogStatus.ERROR);
    }
  }

  replace({required String name, Object? arguments}) {
    if (_navigationKey.currentState != null) {
      Navigator.pushReplacementNamed(_navigationKey.currentState!.context, name,
          arguments: arguments);
    } else {
      kLog("No Navigation State found!", logStatus: LogStatus.ERROR);
    }
  }

  replaceAll({required String name, Object? arguments}) {
    if (_navigationKey.currentState != null) {
      Navigator.pushNamedAndRemoveUntil(
        _navigationKey.currentState!.context,
        name,
        (route) => false,
        arguments: arguments,
      );
    } else {
      kLog("No Navigation State found!", logStatus: LogStatus.ERROR);
    }
  }
}
