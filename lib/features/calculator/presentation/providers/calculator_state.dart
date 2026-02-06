// features/calculator/presentation/providers/calculator_state.dart
import 'package:equatable/equatable.dart';
import '../../../../core/enums/calculator_mode.dart';

class CalculatorState extends Equatable {
  final String expression;
  final String result;
  final CalculatorMode mode;
  final bool isError;
  final String? errorMessage;
  final List<String> expressionHistory;
  final bool showMoreAnswers;

  const CalculatorState({
    this.expression = '',
    this.result = '0',
    this.mode = CalculatorMode.normal,
    this.isError = false,
    this.errorMessage,
    this.expressionHistory = const [],
    this.showMoreAnswers = false,
  });

  @override
  List<Object?> get props => [
        expression,
        result,
        mode,
        isError,
        errorMessage,
        expressionHistory,
        showMoreAnswers,
      ];

  CalculatorState copyWith({
    String? expression,
    String? result,
    CalculatorMode? mode,
    bool? isError,
    String? errorMessage,
    List<String>? expressionHistory,
    bool? showMoreAnswers,
  }) {
    return CalculatorState(
      expression: expression ?? this.expression,
      result: result ?? this.result,
      mode: mode ?? this.mode,
      isError: isError ?? this.isError,
      errorMessage: errorMessage ?? this.errorMessage,
      expressionHistory: expressionHistory ?? this.expressionHistory,
      showMoreAnswers: showMoreAnswers ?? this.showMoreAnswers,
    );
  }

  CalculatorState clearError() {
    return copyWith(isError: false, errorMessage: null);
  }
}