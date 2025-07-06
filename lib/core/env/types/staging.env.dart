import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://3f47-2407-d000-f-607b-1c44-6546-767a-1f33.ngrok-free.app/api";
  }

  @override
  String socketUrl() {
    return "https://3f47-2407-d000-f-607b-1c44-6546-767a-1f33.ngrok-free.app";
  }

  @override
  int isBeta() {
    return 0;
  }
}
