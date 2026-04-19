import 'package:flutter/material.dart';

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});

  final List<String> tips = const [
    "Drink Water",
    "Exercise Daily",
    "Sleep Well",
    "Eat Healthy",
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      padding: const EdgeInsets.all(10),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: tips.map((tip) {
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/detail', arguments: tip);
          },
          child: Hero(
            tag: tip,
            child: Card(
              child: Center(
                child: Text(
                  tip,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}