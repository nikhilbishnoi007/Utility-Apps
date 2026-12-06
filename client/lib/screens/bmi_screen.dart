import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  static const Color _green = Color(0xFF2E9E6B);
  static const Color _underColor = Color(0xFFE8A23A);
  static const Color _normalColor = Color(0xFF2E9E6B);
  static const Color _overColor = Color(0xFFE8833A);
  static const Color _obeseColor = Color(0xFFD64545);

  final TextEditingController _weight = TextEditingController();
  final TextEditingController _feet = TextEditingController();
  final TextEditingController _inch = TextEditingController(text: '0');

  double? _bmi;
  String _category = '';
  Color _color = _normalColor;
  String? _error;

  @override
  void dispose() {
    _weight.dispose();
    _feet.dispose();
    _inch.dispose();
    super.dispose();
  }

  void _reset() {
    setState(() {
      _bmi = null;
      _error = null;
    });
  }

  void _calculate() {
    final wt = double.tryParse(_weight.text.trim());
    final ft = double.tryParse(_feet.text.trim());
    final inch = double.tryParse(_inch.text.trim()) ?? 0;

    if (wt == null || ft == null || wt <= 0 || ft < 0 || inch < 0) {
      setState(() {
        _bmi = null;
        _error = 'Please fill all fields with valid numbers';
      });
      return;
    }

    final totalInches = (ft * 12) + inch;
    if (totalInches <= 0) {
      setState(() {
        _bmi = null;
        _error = 'Height must be greater than zero';
      });
      return;
    }

    final meters = totalInches * 0.0254;
    final bmi = wt / (meters * meters);

    String category;
    Color color;
    if (bmi < 18.5) {
      category = 'Underweight';
      color = _underColor;
    } else if (bmi < 25) {
      category = 'Healthy weight';
      color = _normalColor;
    } else if (bmi < 30) {
      category = 'Overweight';
      color = _overColor;
    } else {
      category = 'Obese';
      color = _obeseColor;
    }

    setState(() {
      _error = null;
      _bmi = bmi;
      _category = category;
      _color = color;
    });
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
                'BMI Calculator',
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Check your body mass index',
                style: textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              _buildField(
                controller: _weight,
                label: 'Weight (kg)',
                icon: Icons.monitor_weight_rounded,
                decimal: true,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildField(
                      controller: _feet,
                      label: 'Height (ft)',
                      icon: Icons.height_rounded,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildField(
                      controller: _inch,
                      label: 'Inches',
                      icon: Icons.straighten_rounded,
                      decimal: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _calculate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _green,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Calculate',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: const TextStyle(fontSize: 13, color: Colors.redAccent),
                ),
              ],
              if (_bmi != null) ...[
                const SizedBox(height: 20),
                _buildResultCard(_bmi!),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool decimal = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: decimal),
      onChanged: (_) => _reset(),
      style: const TextStyle(fontSize: 18),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: _green),
        filled: true,
        fillColor: Colors.grey.withAlpha(25),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _green, width: 2),
        ),
      ),
    );
  }

  Widget _buildResultCard(double bmi) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _color.withAlpha(28),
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
                  color: _color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.monitor_weight_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Your BMI',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                bmi.toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: _color,
                ),
              ),
              const SizedBox(width: 14),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _color,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  _category,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildScale(bmi),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('15', style: TextStyle(fontSize: 12, color: Colors.grey[700])),
              Text('18.5', style: TextStyle(fontSize: 12, color: Colors.grey[700])),
              Text('25', style: TextStyle(fontSize: 12, color: Colors.grey[700])),
              Text('30', style: TextStyle(fontSize: 12, color: Colors.grey[700])),
              Text('40', style: TextStyle(fontSize: 12, color: Colors.grey[700])),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScale(double bmi) {
    final pos = ((bmi.clamp(15.0, 40.0) - 15) / 25).toDouble();

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        return SizedBox(
          height: 22,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 6,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: const SizedBox(
                    height: 10,
                    child: Row(
                      children: [
                        Expanded(flex: 35, child: ColoredBox(color: _underColor)),
                        Expanded(flex: 65, child: ColoredBox(color: _normalColor)),
                        Expanded(flex: 50, child: ColoredBox(color: _overColor)),
                        Expanded(flex: 100, child: ColoredBox(color: _obeseColor)),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: (w * pos - 6).clamp(0.0, w - 12.0).toDouble(),
                top: 0,
                child: Container(
                  width: 12,
                  height: 22,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: const Color(0xFF0B1220),
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}