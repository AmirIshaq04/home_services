import 'package:beatask_flutter/core/env/environment.dart';
import 'package:beatask_flutter/core/env/types/staging.env.dart';

import 'enums.dart';

abstract class Constants {
  static const appName = "EMP Radar";
  static const employeeRef = "employee";
  static const forgotPasswordRef = "forgot password";

  static Environment env = Staging();

  // static List<String> companyTypeList =
  //     CompanyTypeEnum.values.map((e) => e.description).toList();
}
