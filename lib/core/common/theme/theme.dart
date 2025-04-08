import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/common/strings/strings.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/gen/fonts.gen.dart';
import 'package:flutter/material.dart';

//import 'package:get_started_boilerplate/gen/fonts.gen.dart';

import 'primary_colors.dart';
import 'text_themes.dart';

abstract class ThemeOptions {
  static String get font => FontFamily.segoeUI;
}

class ThemeHelper {
  static final Color _lightFocusColor = Colors.black.withOpacity(0.12);
  static final Color _darkFocusColor = Colors.white.withOpacity(0.12);

  static ColorScheme lightColorScheme = ColorScheme(
    primary: PrimaryColors.primary,
    onPrimary: Colors.black,
    secondary: PrimaryColors.secondary,
    onSecondary: const Color(0xFF322942),
    error: Colors.redAccent,
    onError: Colors.white,
    surface: PrimaryColors.snowWhite,
    onSurface: const Color(0xFF241E30),
    onTertiary: Colors.white,
    brightness: Brightness.light,
  );

  static ColorScheme darkColorScheme = ColorScheme(
    primary: PrimaryColors.primary,
    secondary: PrimaryColors.secondary,
    surface: PrimaryColors.onyxBlack,
    error: Colors.redAccent,
    onError: Colors.white,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: Colors.white,
    onTertiary: Colors.black,
    brightness: Brightness.dark,
  );

  static ThemeData lightThemeData =
      themeData(lightColorScheme, _lightFocusColor);
  static ThemeData darkThemeData = themeData(darkColorScheme, _darkFocusColor);

  static ThemeData themeData(ColorScheme colorScheme, Color focusColor) {
    return ThemeData(
      visualDensity: VisualDensity.standard,
      fontFamily: ThemeOptions.font,
      colorScheme: colorScheme,
      canvasColor: colorScheme.surface,
      scaffoldBackgroundColor: colorScheme.surface,
      highlightColor: Colors.transparent,
      focusColor: focusColor,
      textTheme: TextThemes.textTheme(colorScheme),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary.withOpacity(1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          shadowColor: colorScheme.primary,
          elevation: 10,
          visualDensity: const VisualDensity(
            vertical: -4,
            horizontal: -4,
          ),
          padding: EdgeInsets.zero,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.black,
          side: BorderSide(
            color: colorScheme.primary,
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          visualDensity: const VisualDensity(
            vertical: -4,
            horizontal: -4,
          ),
          padding: EdgeInsets.zero,
        ),
      ),
      dividerTheme: DividerThemeData(
        thickness: 1,
        space: 1,
        color: PrimaryColors.blue50,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return Colors.white;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.secondary;
          }
          return Colors.transparent;
        }),
      ),
    );
    // .copyWith(
    //   pageTransitionsTheme: const PageTransitionsTheme(
    //     builders: <TargetPlatform, PageTransitionsBuilder>{
    //       TargetPlatform.android: ZoomPageTransitionsBuilder(),
    //     },
    //   ),
    // );
  }

  static getTheme() =>
      StorageService.getValue(StorageKeys.themeKey) == Strings.light
          ? ThemeMode.light
          : ThemeMode.dark;

  static void changeTheme(String newTheme) {
    StorageService.saveValue(StorageKeys.themeKey, newTheme);
  }
}
