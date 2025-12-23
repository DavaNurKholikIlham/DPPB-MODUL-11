




// kalkulator

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'calculator_state.dart';

// class CalculatorCubit extends Cubit<CalculatorState> {
//   CalculatorCubit() : super(CalculatorState());
//   void input(String value) {
//     // Error jika operator beruntun
//     if (isOperator(value) && state.expression.isNotEmpty) {
//       if (isOperator(state.expression[state.expression.length - 1])) {
//         return emit(state.copyWith(error: "Operator tidak boleh berurutan"));
//       }
//     }
//     emit(state.copyWith(expression: state.expression + value, error: null));
//   }

//   bool isOperator(String v) {
//     return v == "+" || v == "-" || v == "×" || v == "÷";
//   }

//   void backspace() {
//     if (state.expression.isNotEmpty) {
//       emit(
//         state.copyWith(
//           expression: state.expression.substring(
//             0,
//             state.expression.length - 1,
//           ),
//         ),
//       );
//     }
//   }

//   void clear() {
//     emit(CalculatorState());
//   }

//   void calculate() {
//     String exp = state.expression;
//     if (exp.isEmpty) {
//       return emit(state.copyWith(error: "Ekspresi kosong"));
//     }
//     if (isOperator(exp[exp.length - 1])) {
//       return emit(state.copyWith(error: "Ekspresi tidak lengkap"));
//     }
//     String converted = exp.replaceAll("×", "*").replaceAll("÷", "/");
//     try {
//       double result = _evaluate(converted);
//       String hasil = _formatResult(result);
//       List<String> newHistory = List.from(state.history)..add("$exp = $hasil");
//       emit(
//         state.copyWith(
//           result: hasil,
//           expression: "",
//           history: newHistory,
//           error: null,
//         ),
//       );
//     } catch (e) {
//       emit(state.copyWith(error: "Kesalahan perhitungan"));
//     }
//   }

//   double _evaluate(String expression) {
//     // Remove whitespace
//     expression = expression.replaceAll(' ', '');
//     // Handle division by zero
//     if (expression.contains('/0')) {
//       throw Exception('Division by zero');
//     }
//     // Parse and evaluate the expression
//     return _parseExpression(expression);
//   }

//   double _parseExpression(String expression) {
//     // Handle addition and subtraction (lowest precedence)
//     for (int i = expression.length - 1; i >= 0; i--) {
//       if (expression[i] == '+' && i > 0) {
//         double left = _parseExpression(expression.substring(0, i));
//         double right = _parseExpression(expression.substring(i + 1));
//         return left + right;
//       }
//       if (expression[i] == '-' && i > 0) {
//         double left = _parseExpression(expression.substring(0, i));
//         double right = _parseExpression(expression.substring(i + 1));
//         return left - right;
//       }
//     }
//     // Handle multiplication and division (higher precedence)
//     for (int i = expression.length - 1; i >= 0; i--) {
//       if (expression[i] == '*' && i > 0) {
//         double left = _parseExpression(expression.substring(0, i));
//         double right = _parseExpression(expression.substring(i + 1));
//         return left * right;
//       }
//       if (expression[i] == '/' && i > 0) {
//         double left = _parseExpression(expression.substring(0, i));
//         double right = _parseExpression(expression.substring(i + 1));
//         if (right == 0) {
//           throw Exception('Division by zero');
//         }
//         return left / right;
//       }
//     }
//     // Handle negative numbers
//     if (expression.startsWith('-')) {
//       return -_parseExpression(expression.substring(1));
//     }
//     // Parse number
//     return double.parse(expression);
//   }

//   String _formatResult(double result) {
//     // If result is a whole number, show without decimal places
//     if (result == result.toInt()) {
//       return result.toInt().toString();
//     }
//     // Otherwise, show with limited decimal places
//     return result.toStringAsFixed(6).replaceFirst(RegExp(r'\.?0*$'), '');
//   }

//   void clearHistory() {
//     emit(state.copyWith(history: []));
//   }
// }