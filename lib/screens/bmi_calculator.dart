import 'package:flutter/material.dart';
import '../utils/bmi_utils.dart';
import '../utils/color_utils.dart';

class BmiCalculatorApp extends StatefulWidget {
  const BmiCalculatorApp({super.key});

  @override
  State<BmiCalculatorApp> createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorApp> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  int _colorIndex = 0;

  BmiResult? _result;

  Color get _backgroundColor => backgroundColors[_colorIndex];

  Color get _foregroundColor => getContrastingTextColor(_backgroundColor);

  void _cycleBackgroundColor() {
    FocusScope.of(context).unfocus();

    setState(() {
      _colorIndex = (_colorIndex + 1) % backgroundColors.length;
    });
  }

  void _calculateBmi() {
    if (_formKey.currentState!.validate()) {
      final heightCm = double.parse(_heightController.text);
      final weightKg = double.parse(_weightController.text);

      final result = calculateBmi(
        heightCm: heightCm,
        weightKg: weightKg,
      );

      setState(() {
        _result = result;
      });
    }
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: Text(
          'BMI Calculator',
          style: TextStyle(color: _foregroundColor),
        ),
        centerTitle: true,
        backgroundColor: _backgroundColor,
        iconTheme: IconThemeData(color: _foregroundColor),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _cycleBackgroundColor,
        child: Container(
          color: _backgroundColor,
          width: double.infinity,
          height: double.infinity,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.health_and_safety,
                    size: 64,
                    color: _foregroundColor,
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'Enter your height and weight to calculate your BMI.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: _foregroundColor,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Important: BMI is not entirely accurate for all indivduals.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      color: _foregroundColor,
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _heightController,
                    keyboardType: TextInputType.number,
                    validator: validateHeight,
                    decoration: const InputDecoration(
                      labelText: 'Height (50-250)',
                      hintText: 'Example: 170',
                      suffixText: 'cm',
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _weightController,
                    keyboardType: TextInputType.number,
                    validator: validateWeight,
                    decoration: const InputDecoration(
                      labelText: 'Weight (20-300)',
                      hintText: 'Example: 70',
                      suffixText: 'kg',
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 24),

                  ElevatedButton.icon(
                    onPressed: _calculateBmi,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Calculate BMI'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),

                  const SizedBox(height: 24),

                  if (_result != null)
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _foregroundColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _foregroundColor),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'Your BMI',
                            style: TextStyle(
                              fontSize: 20,
                              color: _foregroundColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            _result!.bmi.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 42,
                              color: _foregroundColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            _result!.category,
                            style: TextStyle(
                              fontSize: 24,
                              color: _foregroundColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            _result!.message,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: _foregroundColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 32),

                  Text(
                    'Tap an empty area of the screen to change the background color.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: _foregroundColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}