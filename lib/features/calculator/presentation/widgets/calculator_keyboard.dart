// features/calculator/presentation/widgets/calculator_keyboard.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'calc_button.dart';
import '../../../../core/enums/button_type.dart';
import '../../../../core/enums/calculator_mode.dart';
import '../providers/calculator_provider.dart';

class CalculatorKeyboard extends ConsumerWidget {
  const CalculatorKeyboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calculatorProvider);
    final notifier = ref.read(calculatorProvider.notifier);
    final mode = state.mode;

    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          // Row 1: SHIFT, ALPHA, Mode indicators, DEL, AC
          _buildRow([
            CalcButton(
              label: 'SHIFT',
              type: ButtonType.special,
              currentMode: mode,
              customColor: mode == CalculatorMode.shift 
                ? Colors.orange.shade700 
                : null,
              onPressed: () => notifier.toggleMode(CalculatorMode.shift),
            ),
            CalcButton(
              label: 'ALPHA',
              type: ButtonType.special,
              currentMode: mode,
              customColor: mode == CalculatorMode.alpha 
                ? Colors.red.shade700 
                : null,
              onPressed: () => notifier.toggleMode(CalculatorMode.alpha),
            ),
            CalcButton(
              label: 'MODE',
              type: ButtonType.navigation,
              currentMode: mode,
              onPressed: () {
                // Open mode menu
              },
            ),
            CalcButton(
              label: 'DEL',
              type: ButtonType.special,
              currentMode: mode,
              onPressed: () => notifier.backspace(),
            ),
            CalcButton(
              label: 'AC',
              type: ButtonType.special,
              currentMode: mode,
              onPressed: () => notifier.clear(),
            ),
          ]),

          // Row 2: x⁻¹, nCr, Pol, Hyp, sin
          _buildRow([
            CalcButton(
              label: 'x⁻¹',
              shiftLabel: 'x!',
              alphaLabel: 'A',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('^(-1)'),
              onShiftPressed: () => notifier.insertFunction('!'),
              onAlphaPressed: () => notifier.addToExpression('A'),
            ),
            CalcButton(
              label: 'nCr',
              shiftLabel: 'nPr',
              alphaLabel: 'B',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('nCr'),
              onShiftPressed: () => notifier.insertFunction('nPr'),
              onAlphaPressed: () => notifier.addToExpression('B'),
            ),
            CalcButton(
              label: 'Pol',
              shiftLabel: 'Rec',
              alphaLabel: 'C',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('Pol('),
              onShiftPressed: () => notifier.insertFunction('Rec('),
              onAlphaPressed: () => notifier.addToExpression('C'),
            ),
            CalcButton(
              label: 'Hyp',
              shiftLabel: 'Hyp⁻¹',
              alphaLabel: 'D',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('sinh'),
              onShiftPressed: () => notifier.insertFunction('asinh'),
              onAlphaPressed: () => notifier.addToExpression('D'),
            ),
            CalcButton(
              label: 'sin',
              shiftLabel: 'sin⁻¹',
              alphaLabel: 'E',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('sin'),
              onShiftPressed: () => notifier.insertFunction('asin'),
              onAlphaPressed: () => notifier.addToExpression('E'),
            ),
          ]),

          // Row 3: √, x², ^, log, cos
          _buildRow([
            CalcButton(
              label: '√',
              shiftLabel: '∛',
              alphaLabel: 'F',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('√'),
              onShiftPressed: () => notifier.insertFunction('cbrt'),
              onAlphaPressed: () => notifier.addToExpression('F'),
            ),
            CalcButton(
              label: 'x²',
              shiftLabel: 'x³',
              alphaLabel: 'G',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('x²'),
              onShiftPressed: () => notifier.insertFunction('^3'),
              onAlphaPressed: () => notifier.addToExpression('G'),
            ),
            CalcButton(
              label: '^',
              shiftLabel: '∛x',
              alphaLabel: 'H',
              type: ButtonType.operator,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('^'),
              onShiftPressed: () => notifier.insertFunction('nthroot'),
              onAlphaPressed: () => notifier.addToExpression('H'),
            ),
            CalcButton(
              label: 'log',
              shiftLabel: '10ˣ',
              alphaLabel: 'I',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('log'),
              onShiftPressed: () => notifier.insertFunction('10^'),
              onAlphaPressed: () => notifier.addToExpression('I'),
            ),
            CalcButton(
              label: 'cos',
              shiftLabel: 'cos⁻¹',
              alphaLabel: 'J',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('cos'),
              onShiftPressed: () => notifier.insertFunction('acos'),
              onAlphaPressed: () => notifier.addToExpression('J'),
            ),
          ]),

          // Row 4: (, ), ,, M+, tan
          _buildRow([
            CalcButton(
              label: '(',
              shiftLabel: 'abs',
              alphaLabel: 'K',
              type: ButtonType.operator,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('('),
              onShiftPressed: () => notifier.insertFunction('abs'),
              onAlphaPressed: () => notifier.addToExpression('K'),
            ),
            CalcButton(
              label: ')',
              shiftLabel: 'Ran#',
              alphaLabel: 'L',
              type: ButtonType.operator,
              currentMode: mode,
              onPressed: () => notifier.addToExpression(')'),
              onShiftPressed: () => notifier.insertFunction('rand'),
              onAlphaPressed: () => notifier.addToExpression('L'),
            ),
            CalcButton(
              label: ',',
              shiftLabel: ';',
              alphaLabel: 'M',
              type: ButtonType.operator,
              currentMode: mode,
              onPressed: () => notifier.addToExpression(','),
              onShiftPressed: () => notifier.addToExpression(';'),
              onAlphaPressed: () => notifier.addToExpression('M'),
            ),
            CalcButton(
              label: 'M+',
              shiftLabel: 'M-',
              alphaLabel: 'N',
              type: ButtonType.navigation,
              currentMode: mode,
              onPressed: () {},
              onShiftPressed: () {},
              onAlphaPressed: () => notifier.addToExpression('N'),
            ),
            CalcButton(
              label: 'tan',
              shiftLabel: 'tan⁻¹',
              alphaLabel: 'O',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.insertFunction('tan'),
              onShiftPressed: () => notifier.insertFunction('atan'),
              onAlphaPressed: () => notifier.addToExpression('O'),
            ),
          ]),

          // Row 5: 7, 8, 9, ×, ÷
          _buildRow([
            CalcButton(
              label: '7',
              shiftLabel: '∫',
              alphaLabel: 'P',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('7'),
              onShiftPressed: () => notifier.insertFunction('∫'),
              onAlphaPressed: () => notifier.addToExpression('P'),
            ),
            CalcButton(
              label: '8',
              shiftLabel: 'd/dx',
              alphaLabel: 'Q',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('8'),
              onShiftPressed: () => notifier.insertFunction('d/dx'),
              onAlphaPressed: () => notifier.addToExpression('Q'),
            ),
            CalcButton(
              label: '9',
              shiftLabel: 'Σ',
              alphaLabel: 'R',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('9'),
              onShiftPressed: () => notifier.insertFunction('Σ'),
              onAlphaPressed: () => notifier.addToExpression('R'),
            ),
            CalcButton(
              label: '×',
              shiftLabel: '%',
              alphaLabel: 'S',
              type: ButtonType.operator,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('×'),
              onShiftPressed: () => notifier.addToExpression('%'),
              onAlphaPressed: () => notifier.addToExpression('S'),
            ),
            CalcButton(
              label: '÷',
              shiftLabel: 'Ans',
              alphaLabel: 'T',
              type: ButtonType.operator,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('÷'),
              onShiftPressed: () => notifier.addToExpression('Ans'),
              onAlphaPressed: () => notifier.addToExpression('T'),
            ),
          ]),

          // Row 6: 4, 5, 6, +, -
          _buildRow([
            CalcButton(
              label: '4',
              shiftLabel: 'i',
              alphaLabel: 'U',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('4'),
              onShiftPressed: () => notifier.addToExpression('i'),
              onAlphaPressed: () => notifier.addToExpression('U'),
            ),
            CalcButton(
              label: '5',
              alphaLabel: 'V',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('5'),
              onAlphaPressed: () => notifier.addToExpression('V'),
            ),
            CalcButton(
              label: '6',
              alphaLabel: 'W',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('6'),
              onAlphaPressed: () => notifier.addToExpression('W'),
            ),
            CalcButton(
              label: '+',
              shiftLabel: 'M',
              alphaLabel: 'X',
              type: ButtonType.operator,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('+'),
              onShiftPressed: () {},
              onAlphaPressed: () => notifier.addToExpression('X'),
            ),
            CalcButton(
              label: '-',
              shiftLabel: 'Mat',
              alphaLabel: 'Y',
              type: ButtonType.operator,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('-'),
              onShiftPressed: () {},
              onAlphaPressed: () => notifier.addToExpression('Y'),
            ),
          ]),

          // Row 7: 1, 2, 3, EXP, =
          _buildRow([
            CalcButton(
              label: '1',
              alphaLabel: 'Z',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('1'),
              onAlphaPressed: () => notifier.addToExpression('Z'),
            ),
            CalcButton(
              label: '2',
              shiftLabel: 'e',
              alphaLabel: ' ',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('2'),
              onShiftPressed: () => notifier.insertFunction('e'),
              onAlphaPressed: () => notifier.addToExpression(' '),
            ),
            CalcButton(
              label: '3',
              shiftLabel: 'π',
              alphaLabel: ':',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('3'),
              onShiftPressed: () => notifier.insertFunction('π'),
              onAlphaPressed: () => notifier.addToExpression(':'),
            ),
            CalcButton(
              label: 'EXP',
              shiftLabel: 'ln',
              alphaLabel: '→',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('E'),
              onShiftPressed: () => notifier.insertFunction('ln'),
              onAlphaPressed: () => notifier.addToExpression('→'),
            ),
            CalcButton(
              label: '=',
              type: ButtonType.special,
              flex: 1.0,
              currentMode: mode,
              customColor: Colors.green.shade700,
              onPressed: () => notifier.calculate(),
            ),
          ]),

          // Row 8: 0, ., ×10ˣ, Ans, =
          _buildRow([
            CalcButton(
              label: '0',
              shiftLabel: 'Rnd',
              alphaLabel: '∞',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('0'),
              onShiftPressed: () => notifier.insertFunction('round'),
              onAlphaPressed: () => notifier.addToExpression('∞'),
            ),
            CalcButton(
              label: '.',
              shiftLabel: 'Ran#',
              alphaLabel: '=',
              type: ButtonType.number,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('.'),
              onShiftPressed: () => notifier.insertFunction('rand'),
              onAlphaPressed: () => notifier.addToExpression('='),
            ),
            CalcButton(
              label: '×10ˣ',
              shiftLabel: 'Eng',
              alphaLabel: '<',
              type: ButtonType.function,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('E'),
              onShiftPressed: () {},
              onAlphaPressed: () => notifier.addToExpression('<'),
            ),
            CalcButton(
              label: 'Ans',
              shiftLabel: 'DRG',
              alphaLabel: '>',
              type: ButtonType.navigation,
              currentMode: mode,
              onPressed: () => notifier.addToExpression('Ans'),
              onShiftPressed: () {},
              onAlphaPressed: () => notifier.addToExpression('>'),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildRow(List<Widget> buttons) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: buttons,
      ),
    );
  }
}