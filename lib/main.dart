// main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app.dart';
import 'features/calculator/data/models/calculation_history.dart';
import 'features/settings/data/models/app_settings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapters
  Hive.registerAdapter(CalculationHistoryAdapter());
  Hive.registerAdapter(AppSettingsAdapter());

  // Open boxes
  await Hive.openBox<CalculationHistory>('history');
  await Hive.openBox<AppSettings>('settings');

  // Lock orientation to portrait
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const ProviderScope(child: CalcProApp()));
}
