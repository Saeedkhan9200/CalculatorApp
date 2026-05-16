import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Calculator',
      theme: ThemeData.dark(), // Dark theme calculator ke liye acha lagta hai
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = "0";
  String _expression = "";

  // Button press handle karne ka function
  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        _output = "0";
        _expression = "";
      } else if (buttonText == "=") {
        // Yahan simple evaluation logic hai (Sirf basic operations ke liye)
        try {
          _output = _evaluateExpression(_expression);
        } catch (e) {
          _output = "Error";
        }
      } else {
        if (_output == "0") {
          _expression = buttonText;
          _output = buttonText;
        } else {
          _expression += buttonText;
          _output = _expression;
        }
      }
    });
  }

  // Expression ko calculate karne ka basic tareeqa
  String _evaluateExpression(String exp) {
    // Note: Real apps mein iske liye 'expressions' ya 'math_expressions' package use hota hai.
    // Yeh beginner level par basic logic samajhne ke liye hai.
    if (exp.contains('+')) {
      List<String> parts = exp.split('+');
      return (double.parse(parts[0]) + double.parse(parts[1])).toString();
    } else if (exp.contains('-')) {
      List<String> parts = exp.split('-');
      return (double.parse(parts[0]) - double.parse(parts[1])).toString();
    } else if (exp.contains('x')) {
      List<String> parts = exp.split('x');
      return (double.parse(parts[0]) * double.parse(parts[1])).toString();
    } else if (exp.contains('/')) {
      List<String> parts = exp.split('/');
      double num2 = double.parse(parts[1]);
      if (num2 == 0) return "Can't divide by 0";
      return (double.parse(parts[0]) / num2).toString();
    }
    return exp;
  }

  // Button widget banane ka asan tareeqa
  Widget _buildButton(String buttonText, Color buttonColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(22.0),
            backgroundColor: buttonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50.0), // Rounded buttons
            ),
          ),
          onPressed: () => _buttonPressed(buttonText),
          child: Text(
            buttonText,
            style: const TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: Column(
        children: <Widget>[
          // Display Screen jahan numbers nazar aayenge
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 24.0),
              child: Text(
                _output,
                style: const TextStyle(fontSize: 48.0, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const Divider(height: 1),
          
          // Buttons Layout
          Column(
            children: [
              Row(children: [
                _buildButton("7", Colors.grey[800]!),
                _buildButton("8", Colors.grey[800]!),
                _buildButton("9", Colors.grey[800]!),
                _buildButton("/", Colors.orange),
              ]),
              Row(children: [
                _buildButton("4", Colors.grey[800]!),
                _buildButton("5", Colors.grey[800]!),
                _buildButton("6", Colors.grey[800]!),
                _buildButton("x", Colors.orange),
              ]),
              Row(children: [
                _buildButton("1", Colors.grey[800]!),
                _buildButton("2", Colors.grey[800]!),
                _buildButton("3", Colors.grey[800]!),
                _buildButton("-", Colors.orange),
              ]),
              Row(children: [
                _buildButton("C", Colors.redAccent),
                _buildButton("0", Colors.grey[800]!),
                _buildButton("=", Colors.green),
                _buildButton("+", Colors.orange),
              ]),
            ],
          )
        ],
      ),
    );
  }
}