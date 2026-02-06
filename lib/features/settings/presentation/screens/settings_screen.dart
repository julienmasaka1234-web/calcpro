// features/settings/presentation/screens/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/settings_provider.dart';
import '../../../../core/enums/angle_unit.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Language Section
          _buildSectionHeader('Language', theme),
          Card(
            child: Column(
              children: [
                RadioListTile<String>(
                  title: const Text('English'),
                  value: 'en',
                  groupValue: settings.language,
                  onChanged: (value) {
                    if (value != null) notifier.setLanguage(value);
                  },
                ),
                RadioListTile<String>(
                  title: const Text('Français'),
                  value: 'fr',
                  groupValue: settings.language,
                  onChanged: (value) {
                    if (value != null) notifier.setLanguage(value);
                  },
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Theme Section
          _buildSectionHeader('Theme', theme),
          Card(
            child: Column(
              children: [
                RadioListTile<int>(
                  title: const Text('Classic (Casio)'),
                  subtitle: const Text('Light theme with blue accents'),
                  value: 0,
                  groupValue: settings.themeModeIndex,
                  onChanged: (value) {
                    if (value != null) notifier.setThemeMode(value);
                  },
                ),
                RadioListTile<int>(
                  title: const Text('Dark (TI-84)'),
                  subtitle: const Text('Modern dark theme'),
                  value: 1,
                  groupValue: settings.themeModeIndex,
                  onChanged: (value) {
                    if (value != null) notifier.setThemeMode(value);
                  },
                ),
                RadioListTile<int>(
                  title: const Text('Retro (LCD)'),
                  subtitle: const Text('1980s calculator style'),
                  value: 2,
                  groupValue: settings.themeModeIndex,
                  onChanged: (value) {
                    if (value != null) notifier.setThemeMode(value);
                  },
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Angle Unit Section
          _buildSectionHeader('Angle Unit', theme),
          Card(
            child: Column(
              children: AngleUnit.values.map((unit) {
                return RadioListTile<int>(
                  title: Text(unit.label),
                  value: unit.index,
                  groupValue: settings.angleUnitIndex,
                  onChanged: (value) {
                    if (value != null) notifier.setAngleUnit(value);
                  },
                );
              }).toList(),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Precision Section
          _buildSectionHeader('Display Precision', theme),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Decimal places: ${settings.precision}',
                    style: theme.textTheme.bodyLarge,
                  ),
                  Slider(
                    value: settings.precision.toDouble(),
                    min: 2,
                    max: 15,
                    divisions: 13,
                    label: settings.precision.toString(),
                    onChanged: (value) {
                      notifier.setPrecision(value.toInt());
                    },
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Feedback Section
          _buildSectionHeader('Feedback', theme),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Sound Effects'),
                  subtitle: const Text('Play sounds when pressing buttons'),
                  value: settings.soundEnabled,
                  onChanged: (value) => notifier.toggleSound(),
                ),
                SwitchListTile(
                  title: const Text('Haptic Feedback'),
                  subtitle: const Text('Vibrate when pressing buttons'),
                  value: settings.hapticEnabled,
                  onChanged: (value) => notifier.toggleHaptic(),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Display Options Section
          _buildSectionHeader('Display Options', theme),
          Card(
            child: SwitchListTile(
              title: const Text('Show Alternative Forms'),
              subtitle: const Text('Display fractions, scientific notation, etc.'),
              value: settings.showAlternativeForms,
              onChanged: (value) => notifier.toggleAlternativeForms(),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // About Section
          _buildSectionHeader('About', theme),
          Card(
            child: ListTile(
              title: const Text('Calc Pro'),
              subtitle: const Text('Version 1.0.0'),
              trailing: const Icon(Icons.info_outline),
              onTap: () {
                _showAboutDialog(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Calc Pro',
      applicationVersion: '1.0.0',
      applicationIcon: const FlutterLogo(size: 48),
      children: [
        const Text(
          'A professional scientific calculator and electrical engineering solver app.',
        ),
        const SizedBox(height: 16),
        const Text(
          'Features:\n'
          '• Natural display with LaTeX rendering\n'
          '• Scientific functions\n'
          '• Matrix operations\n'
          '• Electrical engineering solvers\n'
          '• Multiple themes\n'
          '• Offline functionality',
        ),
      ],
    );
  }
}