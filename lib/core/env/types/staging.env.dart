import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    // return "http://localhost:4050";
    return "https://empradarapi.dafilabs.net";
    //return "https://empradarstgapi.dafilabs.net";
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
