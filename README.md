# BMI calculator App

## Description
This Flutter app caluclates a user's **Body Mass Index (BMI)** based on two inputs:
 - Height in centimeters
 - Weight in kilograms

The app validates the input, calculates the BMI, and displays:

- The BMI value
- The BMI category
- A short message depending on BMI

The app also includes simple state management: tapping on an empty area of the
screen cycles the background through different colors

## How to run the app:
1. Make sure Flutter is installed.

```bash
flutter doctor
```
2. Open the project folder in VS Code / Android Studio
3. Install dependencies
```bash
flutter pub get
```

4. Run the app.
```bash
flutter run
```

## Color Palette ##
The app cycles through these 5 background colors:

```bash
Colors.white
Colors.blueGrey
Colors.deepPurple
Colors.teal
Colors.orange
```

# Readable Contrast #
To keep the text and Icons readable, the app checks the background color's lumianance using:
```bash
backgroundColor.computeLuminance()
```

If the background is light, the foreground color becomes dark
If the background is dark, the foreground becomes light.


## Sample Test Inputs ##
170 cm	70 kg	BMI = 24.2	Normal  
180 cm	95 kg	BMI = 29.3	Overweight  
160 cm	45 kg	BMI = 17.6	Underweight  
170 cm	90 kg	BMI = 31.1	Obese  
49 cm	70 kg	Error	N/A	Edge case: height below allowed range  
170 cm	19 kg	Error	N/A	Edge case: weight below allowed range  
blank	70 kg	Error	N/A	Required height field  
170 cm	abc	Error	N/A	Non-numeric weight input  