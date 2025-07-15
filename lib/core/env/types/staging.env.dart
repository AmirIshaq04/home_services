import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://5d1bbcc24f86.ngrok-free.app/api";
  }

  @override
  String socketUrl() {
    return "https://5d1bbcc24f86.ngrok-free.app";
  }

  @override
  int isBeta() {
    return 0;
  }
}
