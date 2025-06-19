import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://a0c1-2407-d000-f-e7b6-183a-9c08-4566-b42a.ngrok-free.app/api";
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
