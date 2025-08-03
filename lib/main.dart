import 'package:beatask_flutter/core/utils/initializer.dart';
import 'package:beatask_flutter/core/utils/language.dart';
import 'package:beatask_flutter/features/initial/inital_material_app.dart';
import 'package:beatask_flutter/features/initial/widgets/deep_link_handler.dart';
import 'package:flutter/material.dart';

void main() async {
  
  Initializer().init(() {
    runApp(
      LanguageInitializer(
        DeepLinkHandler(child: InitialMaterialApp()),
      ),
    );
  });
}

//version built on:   3.27.1
//
