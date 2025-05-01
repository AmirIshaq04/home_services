import 'package:beatask_flutter/core/env/environment.dart';

class Staging extends Environment {
  @override
  String apiUrl() {
     //return "http://localhost:5000/api";
   return "https://3048-110-93-207-214.ngrok-free.app/api"; // ✅ Add /api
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
