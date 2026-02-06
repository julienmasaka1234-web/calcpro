// features/settings/data/models/app_settings.dart
import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/enums/angle_unit.dart';
import '../../../../core/enums/theme_mode.dart';

part 'app_settings.g.dart';

@HiveType(typeId: 1)
class AppSettings extends Equatable {
  @HiveField(0)
  final String language;
  
  @HiveField(1)
  final int precision;
  
  @HiveField(2)
  final int angleUnitIndex;
  
  @HiveField(3)
  final int themeModeIndex;
  
  @HiveField(4)
  final bool soundEnabled;
  
  @HiveField(5)
  final bool hapticEnabled;
  
  @HiveField(6)
  final bool showAlternativeForms;

  @HiveField(7)
  final bool examinationModeEnabled;

  const AppSettings({
    this.language = 'en',
    this.precision = 10,
    this.angleUnitIndex = 0,
    this.themeModeIndex = 0,
    this.soundEnabled = true,
    this.hapticEnabled = true,
    this.showAlternativeForms = true,
    this.examinationModeEnabled = false,
  });

  AngleUnit get angleUnit => AngleUnit.values[angleUnitIndex];
  AppThemeMode get themeMode => AppThemeMode.values[themeModeIndex];

  @override
  List<Object?> get props => [
        language,
        precision,
        angleUnitIndex,
        themeModeIndex,
        soundEnabled,
        hapticEnabled,
        showAlternativeForms,
      examinationModeEnabled,
      ];

  AppSettings copyWith({
    String? language,
    int? precision,
    int? angleUnitIndex,
    int? themeModeIndex,
    bool? soundEnabled,
    bool? hapticEnabled,
    bool? showAlternativeForms,
    bool? examinationModeEnabled,
  }) {
    return AppSettings(
      language: language ?? this.language,
      precision: precision ?? this.precision,
      angleUnitIndex: angleUnitIndex ?? this.angleUnitIndex,
      themeModeIndex: themeModeIndex ?? this.themeModeIndex,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      hapticEnabled: hapticEnabled ?? this.hapticEnabled,
      showAlternativeForms: showAlternativeForms ?? this.showAlternativeForms,
      examinationModeEnabled: examinationModeEnabled ?? this.examinationModeEnabled,
    );
  }

  static AppSettings get defaultSettings => const AppSettings();
}

// NOTE: Run this command to generate .g.dart files:
// flutter pub run build_runner build --delete-conflicting-outputs