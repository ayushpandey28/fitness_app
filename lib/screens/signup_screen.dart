import 'package:flutter/material.dart';
import '../widgets/gradient_background.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final email = TextEditingController();
  final pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Signup", style: TextStyle(fontSize: 24)),
                  TextField(controller: email, decoration: const InputDecoration(labelText: "Email")),
                  TextField(controller: pass, obscureText: true, decoration: const InputDecoration(labelText: "Password")),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Create Account"),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}