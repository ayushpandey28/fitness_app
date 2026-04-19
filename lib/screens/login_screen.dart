import 'package:flutter/material.dart';
import '../widgets/gradient_background.dart';

class LoginScreen extends StatelessWidget {
  final email = TextEditingController();
  final pass = TextEditingController();

  LoginScreen({super.key});

  void login(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/home');
  }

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
                  const Text("Login", style: TextStyle(fontSize: 24)),
                  TextField(controller: email, decoration: const InputDecoration(labelText: "Email")),
                  TextField(controller: pass, obscureText: true, decoration: const InputDecoration(labelText: "Password")),
                  const SizedBox(height: 10),
                  ElevatedButton(onPressed: () => login(context), child: const Text("Login")),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/signup'),
                    child: const Text("Signup"),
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