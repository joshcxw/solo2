class BmiResult {
  final double bmi;
  final String category;
  final String message;

  BmiResult({
    required this.bmi,
    required this.category,
    required this.message,
  });
}

BmiResult calculateBmi({
  required double heightCm,
  required double weightKg,
}) {
  final heightM = heightCm / 100;
  final bmi = weightKg / (heightM * heightM);

  switch(bmi) {
    case < 18.5:
      return BmiResult(
        bmi: bmi,
        category: 'Underweight',
        message: 'You may need to gain some weight.',
      );
    case < 25:
      return BmiResult(
        bmi: bmi,
        category: 'Normal',
        message: 'You are in a healthy BMI range.',
      );
    case < 30:
      return BmiResult(
        bmi: bmi,
        category: 'Overweight',
        message: 'You may want to improve diet or activity.',
      );
    default:
      return BmiResult(
        bmi: bmi,
        category: 'Obese',
        message: 'Consider speaking with a healthcare professional.',
      );
  }
}

String? validateHeight(String? value) {
  if (value == null) {
    return 'Height is required';
  }

  final height = double.tryParse(value);

  if (height == null) {
    return 'Enter a valid number';
  }

  if (height < 50 || height > 250) {
    return 'Height must be between 50 and 250 cm';
  }

  return null;
}

String? validateWeight(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Weight is required';
  }

  final weight = double.tryParse(value);

  if (weight == null) {
    return 'Enter a valid number';
  }

  if (weight < 20 || weight > 300) {
    return 'Weight must be between 20 and 300 kg';
  }

  return null;
}