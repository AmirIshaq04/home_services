// import 'package:beatask_flutter/core/utils/initializer.dart';
// import 'package:beatask_flutter/core/utils/language.dart';
// import 'package:beatask_flutter/features/initial/inital_material_app.dart';
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:app_links/app_links.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
// ///Goto [InitialPage] to setup starting pages of your applications.
// ///
// /// Goto [InitMaterialApp] to setup Material App of your application.
// ///
// ///Goto [RouteServices] to setup routes of your application.
// ///
// ///Goto [Constants] to specify [ENV] & [Constants.appName].
// ///
// ///Setup your
// ///
// ///[pubspec.yaml],
// ///
// ///[package_rename_config.yaml]
// ///
// /// files after running init command of get_started_boilerplate.
// ///
// /// to add a new feature run [mason make feature]
// void main() {
//   ///NOTE:- All initializer things for different projects must be added in [Initializer] class's init method.
//   Initializer().init(() {
//     runApp(
//       LanguageInitializer(
//         InitialMaterialApp(),
//       ),
//     );
//   });
// }

import 'package:app_links/app_links.dart';
import 'package:beatask_flutter/core/utils/initializer.dart';
import 'package:beatask_flutter/core/utils/language.dart';
import 'package:beatask_flutter/features/initial/inital_material_app.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Add this if you decide to use app_links package
  final appLinks = AppLinks();
  appLinks.uriLinkStream.listen((uri) {
    debugPrint('App link received: $uri');
    // Handle your token here
  });

  Initializer().init(() {
    runApp(
      LanguageInitializer(
        InitialMaterialApp(appLinks: appLinks),
      ),
    );
  });
}