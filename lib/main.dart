import 'package:calculator/button_string.dart';
import 'package:calculator/components/my_button.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _list = ButtonString.buttons;
  String _input = '';
  String _result = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculator'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: Column(
        children: [
          Expanded(
            child: Container(
              //input
              alignment: Alignment.bottomRight,
              color: Theme.of(context).colorScheme.onSurface,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    //result
                    alignment: Alignment.centerLeft,
                    child: Text(
                      _result,
                      style: TextStyle(fontSize: 32, color: Colors.white),
                    ),
                  ),
                  Container(
                    alignment: Alignment.centerRight,
                    child: Text(
                      _input,
                      style: TextStyle(fontSize: 32, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
              ),
              itemCount: _list.length,
              itemBuilder: (context, index) {
                final buttonText = _list[index];

                return MyButton(
                  buttonText: buttonText,
                  colorButton: isNumber(_list[index])
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                  buttomTapped: () => _onButtonPressed(buttonText),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  bool isNumber(String number) {
    if (number == '0' ||
        number == '1' ||
        number == '2' ||
        number == '3' ||
        number == '4' ||
        number == '5' ||
        number == '6' ||
        number == '7' ||
        number == '8' ||
        number == '9') {
      return true;
    }

    return false;
  }

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _input = '';
        _result = '';
      } else if (value == 'DEL') {
        _input = _input.substring(0, _input.length - 1);
      } else if (value == '=') {
        _calculate();
      } else if (value == '+/-') {
        value = '-$value';
      } else {
        _input += value;
      }
    });
  }

  void _calculate() {
    String multiplyInput = _input;
    multiplyInput = multiplyInput.replaceAll('x', '*');

    try {
      final parser = GrammarParser();
      final expression = parser.parse(multiplyInput);

      // NEcesito crear el contexto y pasarlo a RealEvaluator
      final context = ContextModel();
      final evaluator = RealEvaluator(context);
      // Returns an int
      final eval = evaluator.evaluate(expression);
      _result = eval.toString();
    } catch (e) {
      _result = 'Error';
    }
  }
}
