import 'package:flutter/material.dart';
import 'theme.dart';

abstract class TextThemes {
  static TextTheme textTheme(ColorScheme colorScheme) => TextTheme(
        bodySmall: TextStyle(
          color: colorScheme.onPrimary.withValues(alpha: 1),
          fontSize: 12,
          // fontFamily: ThemeOptions.font,
          fontWeight: FontWeight.w400,
        ),
        headlineSmall: TextStyle(
          color: colorScheme.onPrimaryContainer.withValues(alpha: 1),
          fontSize: 24,
          // fontFamily: ThemeOptions.font,
          fontWeight: FontWeight.w700,
        ),
        labelLarge: TextStyle(
          color: colorScheme.onPrimary.withValues(alpha: 1),
          fontSize: 12,
          //  fontFamily: ThemeOptions.font,
          fontWeight: FontWeight.w700,
        ),
        labelSmall: TextStyle(
          color: colorScheme.onPrimary.withValues(alpha: 1),
          fontSize: 8,
          // fontFamily: ThemeOptions.font,
          fontWeight: FontWeight.w500,
        ),
        labelMedium: TextStyle(
          color: colorScheme.onPrimary.withValues(alpha: 1),
          fontSize: 10,
          // fontFamily: ThemeOptions.font,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          color: colorScheme.primary.withValues(alpha: 1),
          fontSize: 20,
          // fontFamily: ThemeOptions.font,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: TextStyle(
          color: colorScheme.onPrimary.withValues(alpha: 1),
          fontSize: 17,
          // fontFamily: ThemeOptions.font,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: TextStyle(
          color: colorScheme.onPrimary.withValues(alpha: 1),
          fontSize: 14,
          //fontFamily: ThemeOptions.font,
          fontWeight: FontWeight.w700,
        ),
      );
}
