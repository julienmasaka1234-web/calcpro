// features/calculator/presentation/providers/calculator_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:hive/hive.dart';
import 'calculator_state.dart';
import '../../../../core/enums/calculator_mode.dart';
import '../../../../core/utils/math_parser.dart';
import '../../../../core/utils/haptic_feedback.dart';
import '../../../../core/utils/sound_manager.dart';
import '../../../settings/presentation/providers/settings_provider.dart';
import '../../data/models/calculation_history.dart';

final calculatorProvider =
    StateNotifierProvider<CalculatorNotifier, CalculatorState>((ref) {
  return CalculatorNotifier(ref);
});

class CalculatorNotifier extends StateNotifier<CalculatorState> {
  final Ref ref;
  final MathParser _parser = MathParser();
  final _uuid = const Uuid();

  CalculatorNotifier(this.ref) : super(const CalculatorState());

  void addToExpression(String value) {
    _playFeedback();
    
    // Clear error if any
    if (state.isError) {
      state = state.clearError();
    }

    // Reset mode after input unless it's alpha mode for multi-char input
    final newMode = state.mode == CalculatorMode.alpha
        ? CalculatorMode.alpha
        : CalculatorMode.normal;

    state = state.copyWith(
      expression: state.expression + value,
      mode: newMode,
    );
  }

  void setMode(CalculatorMode mode) {
    _playFeedback();
    state = state.copyWith(mode: mode);
  }

  void toggleMode(CalculatorMode mode) {
    _playFeedback();
    state = state.copyWith(
      mode: state.mode == mode ? CalculatorMode.normal : mode,
    );
  }

  void backspace() {
    _playFeedback();
    if (state.expression.isEmpty) return;

    state = state.copyWith(
      expression: state.expression.substring(0, state.expression.length - 1),
    );
  }

  void clear() {
    _playFeedback();
    state = const CalculatorState();
  }

  void clearEntry() {
    _playFeedback();
    state = state.copyWith(expression: '');
  }

  Future<void> calculate() async {
    _playFeedback();
    
    if (state.expression.isEmpty) return;

    try {
      final settings = ref.read(settingsProvider);
      final result = await _parser.evaluate(
        state.expression,
        angleUnit: settings.angleUnit,
        precision: settings.precision,
      );

      state = state.copyWith(
        result: result,
        isError: false,
        expressionHistory: [...state.expressionHistory, state.expression],
      );

      // Save to history
      await _saveToHistory(state.expression, result);
    } catch (e) {
      state = state.copyWith(
        isError: true,
        errorMessage: 'Math Error',
        result: 'Error',
      );
      SoundManager.playError();
    }
  }

  void toggleMoreAnswers() {
    state = state.copyWith(showMoreAnswers: !state.showMoreAnswers);
  }

  void insertFunction(String function) {
    _playFeedback();
    
    // Functions that need parentheses
    if (['sin', 'cos', 'tan', 'log', 'ln', 'sqrt', 'abs'].contains(function)) {
      addToExpression('$function(');
    } else if (function == 'x²') {
      addToExpression('^2');
    } else if (function == '√') {
      addToExpression('sqrt(');
    } else if (function == 'π') {
      addToExpression('π');
    } else if (function == 'e') {
      addToExpression('e');
    } else {
      addToExpression(function);
    }
  }

  Future<void> _saveToHistory(String expression, String result) async {
    try {
      final box = Hive.box<CalculationHistory>('history');
      final history = CalculationHistory(
        id: _uuid.v4(),
        expression: expression,
        result: result,
        timestamp: DateTime.now(),
      );
      await box.add(history);

      // Keep only last 100 items
      if (box.length > 100) {
        await box.deleteAt(0);
      }
    } catch (e) {
      // Silently fail - history is not critical
    }
  }

  void _playFeedback() {
    final settings = ref.read(settingsProvider);
    if (settings.hapticEnabled) {
      HapticFeedbackHelper.light();
    }
    if (settings.soundEnabled) {
      SoundManager.playClick();
    }
  }
}