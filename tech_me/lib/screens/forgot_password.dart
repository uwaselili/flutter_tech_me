import 'package:flutter/material.dart';
import '../widgets/logo.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            const SizedBox(height: 50),
            const TechMeLogo(),
            const SizedBox(height: 40),
            const Text("Changing Password", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextFormField(decoration: const InputDecoration(labelText: "New Password", suffixIcon: Icon(Icons.lock_outline))),
            TextFormField(decoration: const InputDecoration(labelText: "Confirm Password", suffixIcon: Icon(Icons.lock_outline))),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF5252), minimumSize: const Size(200, 50)),
              child: const Text("Forgot", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}