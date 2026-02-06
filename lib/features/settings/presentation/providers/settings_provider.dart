// features/settings/presentation/providers/settings_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../../data/models/app_settings.dart';

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AppSettings>((ref) {
  return SettingsNotifier();
});

class SettingsNotifier extends StateNotifier<AppSettings> {
  SettingsNotifier() : super(AppSettings.defaultSettings) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final box = Hive.box<AppSettings>('settings');
      if (box.isNotEmpty) {
        state = box.getAt(0) ?? AppSettings.defaultSettings;
      }
    } catch (e) {
      // Use default settings on error
    }
  }

  Future<void> _saveSettings() async {
    try {
      final box = Hive.box<AppSettings>('settings');
      await box.clear();
      await box.add(state);
    } catch (e) {
      // Silently fail
    }
  }

  void setLanguage(String language) {
    state = state.copyWith(language: language);
    _saveSettings();
  }

  void setPrecision(int precision) {
    state = state.copyWith(precision: precision);
    _saveSettings();
  }

  void setAngleUnit(int index) {
    state = state.copyWith(angleUnitIndex: index);
    _saveSettings();
  }

  void setThemeMode(int index) {
    state = state.copyWith(themeModeIndex: index);
    _saveSettings();
  }

  void toggleSound() {
    state = state.copyWith(soundEnabled: !state.soundEnabled);
    _saveSettings();
  }

  void toggleHaptic() {
    state = state.copyWith(hapticEnabled: !state.hapticEnabled);
    _saveSettings();
  }

  void toggleAlternativeForms() {
    state = state.copyWith(
      showAlternativeForms: !state.showAlternativeForms,
    );
    _saveSettings();
  }
}