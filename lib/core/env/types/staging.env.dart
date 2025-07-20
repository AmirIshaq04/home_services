import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://8dcdd893253b.ngrok-free.app/api";
  }

  @override
  String socketUrl() {
    return "https://8dcdd893253b.ngrok-free.app";
  }

  @override
  int isBeta() {
    return 0;
  }
}
