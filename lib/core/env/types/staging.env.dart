import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://0835-2407-d000-f-692f-6599-5491-540d-bb9b.ngrok-free.app/api";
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
