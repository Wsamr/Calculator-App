import 'package:calculator_ui_and_logic/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:function_tree/function_tree.dart';
import 'dart:math';

class CalculatorUiAndLogic extends StatefulWidget {
  const CalculatorUiAndLogic({super.key});

  @override
  State<CalculatorUiAndLogic> createState() => _CalculatorUiAndLogicState();
}

class _CalculatorUiAndLogicState extends State<CalculatorUiAndLogic> {
  String userInput = "";

  String result = "";
  ValueNotifier<String> userInputNotifier = ValueNotifier("");
  ValueNotifier<String> resultNotifier = ValueNotifier("");
  final List<List<String>> buttons = [
    ['AC', '⌫', '%', '/'],
    ['7', '8', '9', '*'],
    ['4', '5', '6', '-'],
    ['1', '2', '3', '+'],
    ['00', '0', '.', '='],
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: -size.height * .1,
            right: -size.width * .13,
            child: Image.asset("assets/images/Ellipse _2.png", width: 230),
          ),
          Positioned(
            bottom: -50,
            left: -35,
            child: Image.asset("assets/images/Ellipse _2.png", width: 230),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: ListenableBuilder(
                        listenable: Listenable.merge([
                          userInputNotifier,
                          resultNotifier,
                        ]),
                        builder: (context, child) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  userInputNotifier.value,
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 30,
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  resultNotifier.value,
                                  style: TextStyle(fontSize: 40),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: buttons.map((row) {
                        return Column(
                          children: [
                            Row(
                              spacing: size.width * .05,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: row.map((e) {
                                return CustomButtonWidget(
                                  title: e,
                                  color: _getButtonColor(e),
                                  textColor: _getTextColor(e),
                                  onTap: () => _calFun(e),
                                );
                              }).toList(),
                            ),
                            SizedBox(height: size.height * .03),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  _calFun(String text) {
    if (text == 'AC') {
      userInputNotifier.value = "";
      resultNotifier.value = "";
    } else if (text == '⌫') {
      userInputNotifier.value = userInputNotifier.value.replaceFirst(
        RegExp(r'.$'),
        '',
      );
      if (userInputNotifier.value != "") {
        _calculateResult(text);
      } else {
        resultNotifier.value = "";
      }
    } else if (text == '=') {
      _calculateResult(text);
      // resultNotifier.value = calculate(userInput).toString();
    } else {
      userInputNotifier.value += text;

      _calculateResult(text);
    }
  }

  double calculate(String input) {
    //1+2
    try {
      input = input.replaceAll(' ', '');
      if (input.contains('+')) {
        var parts = input.split('+');
        return calculate(parts[0]) + calculate(parts[1]);
      } else if (input.contains('-')) {
        var parts = input.split('-');
        return calculate(parts[0]) - calculate(parts[1]);
      } else if (input.contains("*")) {
        var parts = input.split('*');
        return calculate(parts[0]) * calculate(parts[1]);
      } else if (input.contains("/")) {
        var parts = input.split('/');
        return calculate(parts[0]) / calculate(parts[1]);
      } else if (input.startsWith('(') && input.endsWith(')')) {
        return calculate(input.substring(1, input.length - 1));
      }
      return double.parse(input);
    } catch (e) {
      return -1;
    }
  }

  _calculateResult(String text) {
    final last = userInputNotifier.value.toString().substring(
      userInputNotifier.value.toString().length - 1,
    );
    double res = 0;
    if (last == "+" ||
        last == "*" ||
        last == "/" ||
        last == "-" ||
        last == "%") {
      return null;
    } else {
      resultNotifier.value = userInputNotifier.value.interpret().toString();
    }
  }
}

Color _getButtonColor(String text) {
  if (text == 'AC' || text == '⌫') {
    return Colors.white;
  }
  if (text == '+' || text == '-' || text == '*' || text == '/') {
    return Color(0xffADE2FF);
  }
  if (text == '=') return Colors.red;
  return Colors.white;
}

Color _getTextColor(String text) {
  if (text == 'AC' || text == '⌫') return Colors.red;
  if (text == '=') return Colors.white;
  return Colors.blue;
}

// "1"
//user="1"
//res=""

//"2"
//user="12"
//result=""

//"+"
