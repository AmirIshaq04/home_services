import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    // return "https://0935-2407-d000-f-8ff2-d981-b4e1-6f1-80ee.ngrok-free.app/api";
    return "https://2a16-223-123-11-170.ngrok-free.app/api";
  }

  @override
  String socketUrl() {
    return "";
  }

  @override
  int isBeta() {
    return 0;
  }
}
