// core/themes/app_theme.dart
import 'package:flutter/material.dart';
import '../enums/theme_mode.dart';
import 'classic_theme.dart';
import 'dark_theme.dart';
import 'retro_theme.dart';

class AppTheme {
  static ThemeData getTheme(AppThemeMode mode) {
    switch (mode) {
      case AppThemeMode.classic:
        return ClassicTheme.theme;
      case AppThemeMode.dark:
        return DarkTheme.theme;
      case AppThemeMode.retro:
        return RetroTheme.theme;
    }
  }
}