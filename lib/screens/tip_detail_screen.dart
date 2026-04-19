import 'package:flutter/material.dart';

class TipDetailScreen extends StatelessWidget {
  const TipDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tip = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(title: const Text("Tip Detail")),
      body: Center(
        child: Hero(
          tag: tip,
          child: Material(
            color: Colors.transparent,
            child: Text(
              tip,
              style: const TextStyle(fontSize: 24),
            ),
          ),
        ),
      ),
    );
  }
}