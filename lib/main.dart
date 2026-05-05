import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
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
  String _display = '0';
  String _expression = '';
  double _num1 = 0;
  double _num2 = 0;
  String _operator = '';
  bool _newNumber = false;

  void _onNumber(String number) {
    setState(() {
      if (_newNumber || _display == '0') {
        _display = number;
        _newNumber = false;
      } else {
        _display = _display + number;
      }
      _expression = _expression + number;
    });
  }

  void _onOperator(String operator) {
    setState(() {
      _num1 = double.parse(_display);
      _operator = operator;
      _expression = _expression + ' $operator ';
      _newNumber = true;
    });
  }

  void _onEquals() {
    setState(() {
      _num2 = double.parse(_display);
      double result = 0;

      switch (_operator) {
        case '+':
          result = _num1 + _num2;
          break;
        case '-':
          result = _num1 - _num2;
          break;
        case '×':
          result = _num1 * _num2;
          break;
        case '÷':
          if (_num2 != 0) {
            result = _num1 / _num2;
          } else {
            _display = 'Error';
            _expression = '';
            return;
          }
          break;
      }

      _expression = '';
      _display = result % 1 == 0
          ? result.toInt().toString()
          : result.toStringAsFixed(2);
      _newNumber = true;
    });
  }

  void _onClear() {
    setState(() {
      _display = '0';
      _expression = '';
      _num1 = 0;
      _num2 = 0;
      _operator = '';
      _newNumber = false;
    });
  }

  void _onDelete() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
        _expression = _expression.substring(0, _expression.length - 1);
      } else {
        _display = '0';
      }
    });
  }

  Widget _buildButton(String label, _BtnType type, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Material(
          color: _bgColor(type),
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              if (type == _BtnType.num) _onNumber(label);
              if (type == _BtnType.op) _onOperator(label);
              if (type == _BtnType.eq) _onEquals();
              if (label == 'AC') _onClear();
              if (label == '⌫') _onDelete();
            },
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: type == _BtnType.eq ? 26 : 20,
                  fontWeight: FontWeight.w500,
                  color: _textColor(type),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _bgColor(_BtnType type) {
    switch (type) {
      case _BtnType.num:
        return const Color(0xFF2A2A3E);
      case _BtnType.op:
        return const Color(0xFF1A1A2E);
      case _BtnType.fn:
        return const Color(0xFF252535);
      case _BtnType.eq:
        return const Color(0xFFA594F9);
    }
  }

  Color _textColor(_BtnType type) {
    switch (type) {
      case _BtnType.num:
        return Colors.white;
      case _BtnType.op:
        return const Color(0xFFA594F9);
      case _BtnType.fn:
        return Colors.white60;
      case _BtnType.eq:
        return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: SafeArea(
        child: Column(
          children: [
            // ── Display ──
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _expression,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.4),
                        letterSpacing: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _display,
                      style: const TextStyle(
                        fontSize: 52,
                        fontWeight: FontWeight.w300,
                        color: Colors.white,
                        letterSpacing: -1,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),

            Divider(
              color: Colors.white.withOpacity(0.08),
              thickness: 1,
              height: 1,
            ),

            // ── Keypad ──
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _buildButton('AC', _BtnType.fn),
                        _buildButton('⌫', _BtnType.fn),
                        _buildButton('%', _BtnType.fn),
                        _buildButton('÷', _BtnType.op),
                      ],
                    ),
                    Row(
                      children: [
                        _buildButton('7', _BtnType.num),
                        _buildButton('8', _BtnType.num),
                        _buildButton('9', _BtnType.num),
                        _buildButton('×', _BtnType.op),
                      ],
                    ),
                    Row(
                      children: [
                        _buildButton('4', _BtnType.num),
                        _buildButton('5', _BtnType.num),
                        _buildButton('6', _BtnType.num),
                        _buildButton('-', _BtnType.op),
                      ],
                    ),
                    Row(
                      children: [
                        _buildButton('1', _BtnType.num),
                        _buildButton('2', _BtnType.num),
                        _buildButton('3', _BtnType.num),
                        _buildButton('+', _BtnType.op),
                      ],
                    ),
                    Row(
                      children: [
                        _buildButton('0', _BtnType.num, flex: 2),
                        _buildButton('.', _BtnType.num),
                        _buildButton('=', _BtnType.eq),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _BtnType { num, op, fn, eq }
