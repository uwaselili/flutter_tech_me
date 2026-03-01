import 'package:flutter/material.dart';
import '../widgets/logo.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 40),
              const TechMeLogo(),
              const Text("Register!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              _buildInput("Username", "Enter your Name", Icons.person_outline),
              _buildInput("Email", "Enter your Email", Icons.email_outlined),
              _buildInput("Phone Number", "Enter your Phone number", Icons.phone_outlined),
              _buildInput("Password", "Enter your Password", Icons.lock_outline, isPass: true),
              _buildInput("Confirm Password", "Confirm your Password", Icons.lock_outline, isPass: true),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () { if(_formKey.currentState!.validate()) Navigator.pop(context); },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF5252), minimumSize: const Size(double.infinity, 50)),
                child: const Text("Register", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String label, String hint, IconData icon, {bool isPass = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          TextFormField(
            obscureText: isPass,
            decoration: InputDecoration(hintText: hint, prefixIcon: Icon(icon)),
            validator: (v) => (v == null || v.isEmpty) ? "$label is required" : null,
          ),
        ],
      ),
    );
  }
}