// features/calculator/presentation/screens/calculator_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/calculator_display.dart';
import '../widgets/calculator_keyboard.dart';
import '../widgets/more_answers_panel.dart';
import '../providers/calculator_provider.dart';
import '../../../settings/presentation/screens/settings_screen.dart';
import '../../../electrical/presentation/screens/electrical_home_screen.dart';

class CalculatorScreen extends ConsumerWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calculatorProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calc Pro'),
        actions: [
          IconButton(
            icon: const Icon(Icons.electrical_services),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ElectricalHomeScreen(),
                ),
              );
            },
            tooltip: 'Electrical Solvers',
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              _showHistoryDialog(context);
            },
            tooltip: 'History',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            },
            tooltip: 'Settings',
          ),
        ],
      ),
      body: Column(
        children: [
          // Display area
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: const CalculatorDisplay(),
          ),

          // "More answers" button
          if (!state.isError && state.result != '0')
            TextButton.icon(
              onPressed: () {
                ref.read(calculatorProvider.notifier).toggleMoreAnswers();
              },
              icon: Icon(
                state.showMoreAnswers
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
              ),
              label: Text(
                state.showMoreAnswers ? 'Hide details' : 'More answers',
              ),
            ),

          // More answers panel (expandable)
          if (state.showMoreAnswers && !state.isError)
            Expanded(
              child: SingleChildScrollView(
                child: MoreAnswersPanel(
                  expression: state.expression,
                  result: state.result,
                ),
              ),
            ),

          // Keyboard
          Expanded(
            flex: state.showMoreAnswers ? 0 : 1,
            child: const CalculatorKeyboard(),
          ),
        ],
      ),
    );
  }

  void _showHistoryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Calculation History'),
        content: SizedBox(
          width: double.maxFinite,
          child: const Text('History feature coming soon!'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}