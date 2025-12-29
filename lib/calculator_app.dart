import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _AppState();
}

class _AppState extends State<CalculatorApp> {
  String display = '';
  final List<String> buttons = [
    'AC',
    '%',
    'X',
    '/',
    '7',
    '8',
    '9',
    '*',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '00',
    '0',
    '.',
    '=',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black12,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Icon(Icons.fullscreen_exit, size: 40),
              Spacer(),
              Icon(Icons.calculate, size: 40),
              SizedBox(width: 20),
              Icon(Icons.grid_view, size: 40),
              SizedBox(width: 20),
              Icon(Icons.more_vert, size: 40),
            ],
          ),
        ),
      ),

      body: Column(
        mainAxisAlignment: .end,
        children: [
          Container(
            width: double.infinity,
            height: 140,
            padding: const EdgeInsets.all(20),
            alignment: Alignment.centerRight,
            color: Colors.black12,
            child: Text(
              display.isEmpty ? '0' : display,
              style: TextStyle(fontSize: 32),
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(25),
              itemCount: buttons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.7,
              ),
              itemBuilder: (context, index) {
                return SizedBox(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        String value = buttons[index];

                        if (value == 'AC') {
                          display = '';
                        } else if (value == '=') {
                          try {
                            String finalExpression = display.replaceAll(
                              'X',
                              '*',
                            );
                            Parser parser = Parser();
                            Expression expression = parser.parse(
                              finalExpression,
                            );
                            ContextModel contextModel = ContextModel();

                            double result = expression.evaluate(
                              EvaluationType.REAL,
                              contextModel,
                            );

                            display = result.toString();
                          } catch (e) {
                            display = 'Error';
                          }
                        } else if (value == 'X') {
                          display = display.substring(0, display.length - 1);
                          setState(() {});
                        } else {
                          display += value;
                        }
                      });
                    },
                    child: Text(buttons[index], style: TextStyle(fontSize: 30)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
