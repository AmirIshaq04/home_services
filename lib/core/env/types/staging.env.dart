import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://b427-2407-d000-f-a326-a5ae-6c26-a053-de9e.ngrok-free.app/api";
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
