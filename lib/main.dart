import 'package:flutter/material.dart';

void main() => runApp(const CompetitionCalculator());

class CompetitionCalculator extends StatefulWidget {
  const CompetitionCalculator({super.key});

  @override
  State<CompetitionCalculator> createState() => _CompetitionCalculatorState();
}

class _CompetitionCalculatorState extends State<CompetitionCalculator> {
  bool _isDarkMode = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: CalculatorScreen(
        isDarkMode: _isDarkMode,
        onThemeToggle: () => setState(() => _isDarkMode = !_isDarkMode),
      ),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const CalculatorScreen({super.key, required this.isDarkMode, required this.onThemeToggle});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = "0";
  double _num1 = 0;
  String _op = "";

  void _onPressed(String btn) {
    setState(() {
      if (btn == "AC") {
        _output = "0";
        _num1 = 0;
        _op = "";
      } else if (btn == "+" || btn == "-" || btn == "×" || btn == "÷") {
        _num1 = double.parse(_output);
        _op = btn;
        _output = "0";
      } else if (btn == "=") {
        double num2 = double.parse(_output);
        if (_op == "+") _output = (_num1 + num2).toString();
        if (_op == "-") _output = (_num1 - num2).toString();
        if (_op == "×") _output = (_num1 * num2).toString();
        if (_op == "÷") _output = num2 == 0 ? "Error" : (_num1 / num2).toString();
        
        if (_output.endsWith(".0")) _output = _output.split(".")[0];
      } else {
        _output = (_output == "0") ? btn : _output + btn;
      }
    });
  }


  Widget _buildButton(String text, Color color, {bool isWide = false}) {
    return Expanded(
      flex: isWide ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: InkWell(
          onTap: () => _onPressed(text),
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withOpacity(0.5), width: 2),
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.1), blurRadius: 10, spreadRadius: 1),
              ],
            ),
            height: 80,
            child: Center(
              child: Text(text, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w300, color: widget.isDarkMode ? Colors.white : Colors.black)),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDarkMode ? const Color(0xFF121212) : const Color(0xFFF5F5F5),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onThemeToggle,
          )
        ],
      ),
      body: Column(
        children: [
          // DISPLAY AREA
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
              child: SingleChildScrollView(
                reverse: true,
                child: Text(_output, 
                  style: TextStyle(fontSize: 80, fontWeight: FontWeight.w200, 
                  color: widget.isDarkMode ? Colors.white : Colors.black)),
              ),
            ),
          ),
          // BUTTON GRID
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            decoration: BoxDecoration(
              color: widget.isDarkMode ? Colors.white10 : Colors.black.withOpacity(0.05),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              children: [
                Row(children: [
                  _buildButton("AC", Colors.redAccent),
                  _buildButton("+/-", Colors.blueGrey),
                  _buildButton("%", Colors.blueGrey),
                  _buildButton("÷", Colors.orange),
                ]),
                Row(children: [
                  _buildButton("7", Colors.blueGrey), _buildButton("8", Colors.blueGrey),
                  _buildButton("9", Colors.blueGrey), _buildButton("×", Colors.orange),
                ]),
                Row(children: [
                  _buildButton("4", Colors.blueGrey), _buildButton("5", Colors.blueGrey),
                  _buildButton("6", Colors.blueGrey), _buildButton("-", Colors.orange),
                ]),
                Row(children: [
                  _buildButton("1", Colors.blueGrey), _buildButton("2", Colors.blueGrey),
                  _buildButton("3", Colors.blueGrey), _buildButton("+", Colors.orange),
                ]),
                Row(children: [
                  _buildButton("0", Colors.blueGrey, isWide: true),
                  _buildButton("=", Colors.green),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}