import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://b9ff-2407-d000-f-ee51-dc77-8097-4e13-f6e7.ngrok-free.app/api";
  }

  @override
  String socketUrl() {
    return "https://b9ff-2407-d000-f-ee51-dc77-8097-4e13-f6e7.ngrok-free.app";
  }

  @override
  int isBeta() {
    return 0;
  }
}
