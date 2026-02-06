import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/themes/app_theme.dart';
import 'features/settings/presentation/providers/settings_provider.dart';
import 'features/calculator/presentation/screens/calculator_screen.dart';

class CalcProApp extends ConsumerWidget {
  const CalcProApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return MaterialApp(
      title: 'Calc Pro',
      debugShowCheckedModeBanner: false,

      // Theme
      theme: AppTheme.getTheme(settings.themeMode),

      // Localization
      locale: Locale(settings.language),
      supportedLocales: const [Locale('en', ''), Locale('fr', '')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Home
      home: const CalculatorScreen(),
    );
  }
}
