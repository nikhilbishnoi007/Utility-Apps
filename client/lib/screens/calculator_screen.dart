import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  static const Color _blue = Color(0xFF02569B);

  final TextEditingController _first = TextEditingController();
  final TextEditingController _second = TextEditingController();

  String _result = '0';
  String? _error;

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  double? _parse(TextEditingController c) => double.tryParse(c.text.trim());

  String _format(double v) {
    if (v == v.roundToDouble() && v.abs() < 1e15) return v.toInt().toString();
    return v.toStringAsFixed(4).replaceFirst(RegExp(r'\.?0+$'), '');
  }

  void _calculate(String op) {
    final a = _parse(_first);
    final b = _parse(_second);

    if (a == null || b == null) {
      setState(() => _error = 'Enter both numbers');
      return;
    }
    if (op == '÷' && b == 0) {
      setState(() => _error = 'Cannot divide by zero');
      return;
    }

    final r = switch (op) {
      '+' => a + b,
      '−' => a - b,
      '×' => a * b,
      _ => a / b,
    };

    setState(() {
      _error = null;
      _result = _format(r);
    });
  }

  void _reset() {
    setState(() {
      _result = '0';
      _error = null;
    });
  }

  void _clear() {
    _first.clear();
    _second.clear();
    _reset();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          // bottom padding taaki floating bottom bar ke neeche content na chhupe
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 110),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Calculator',
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Quick arithmetic',
                style: textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              _buildResultCard(),
              const SizedBox(height: 20),
              _buildField(_first, 'First number'),
              const SizedBox(height: 12),
              _buildField(_second, 'Second number'),
              const SizedBox(height: 20),
              Row(
                children: [
                  _opButton('+'),
                  const SizedBox(width: 12),
                  _opButton('−'),
                  const SizedBox(width: 12),
                  _opButton('×'),
                  const SizedBox(width: 12),
                  _opButton('÷'),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: _clear,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Clear'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _blue,
                    side: const BorderSide(color: _blue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _blue.withAlpha(28),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.calculate_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Result',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              _result,
              style: const TextStyle(
                fontSize: 44,
                fontWeight: FontWeight.bold,
                color: _blue,
              ),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: const TextStyle(fontSize: 13, color: Colors.redAccent),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      onChanged: (_) => _reset(),
      style: const TextStyle(fontSize: 18),
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey.withAlpha(25),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _blue, width: 2),
        ),
      ),
    );
  }

  Widget _opButton(String op) {
    return Expanded(
      child: SizedBox(
        height: 56,
        child: ElevatedButton(
          onPressed: () => _calculate(op),
          style: ElevatedButton.styleFrom(
            backgroundColor: _blue,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Text(op, style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}