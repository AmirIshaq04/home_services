import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://47fe19346148.ngrok-free.app/api";
  }

  @override
  String socketUrl() {
    return "https://47fe19346148.ngrok-free.app";
  }

  @override
  int isBeta() {
    return 0;
  }
}
