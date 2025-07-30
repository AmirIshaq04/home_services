import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://fc5c030da61c.ngrok-free.app/api";
  }

  @override
  String socketUrl() {
    return "https://fc5c030da61c.ngrok-free.app";
  }

  @override
  int isBeta() {
    return 0;
  }
}
