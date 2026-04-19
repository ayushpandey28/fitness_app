import 'package:flutter/material.dart';
import '../widgets/gradient_background.dart';

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final height = TextEditingController();
  final weight = TextEditingController();

  double bmi = 0;
  String result = "";

  void calculate() {
    double h = double.tryParse(height.text) ?? 0;
    double w = double.tryParse(weight.text) ?? 0;

    if (h <= 0 || w <= 0) {
      setState(() => result = "Enter valid values");
      return;
    }

    double hm = h / 100;
    bmi = w / (hm * hm);

    if (bmi < 18.5) result = "Underweight";
    else if (bmi < 25) result = "Normal";
    else result = "Overweight";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    const Text("BMI Calculator"),
                    TextField(controller: height, decoration: const InputDecoration(labelText: "Height")),
                    TextField(controller: weight, decoration: const InputDecoration(labelText: "Weight")),
                    ElevatedButton(onPressed: calculate, child: const Text("Calculate")),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    Text("BMI: ${bmi.toStringAsFixed(2)}"),
                    Text(result),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}