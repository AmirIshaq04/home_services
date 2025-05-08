import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
    return "https://b936-110-93-207-214.ngrok-free.app/api";
    //return "https://6b74-154-192-219-65.ngrok-free.app/api";
    //return "http://localhost:5000/api";
    //return "https://3048-110-93-207-214.ngrok-free.app/api";
    //return "https://3048-110-93-207-214.ngrok-free.app/api";
    // return "https://07a6-110-93-207-214.ngrok-free.app/api";
    //return "https://07a6-110-93-207-214.ngrok-free.app/api";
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
