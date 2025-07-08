import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://2aedc7c03722.ngrok-free.app/api";
  }

  @override
  String socketUrl() {
    return "https://2aedc7c03722.ngrok-free.app";
  }

  @override
  int isBeta() {
    return 0;
  }
}
