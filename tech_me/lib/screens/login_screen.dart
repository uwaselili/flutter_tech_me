import 'package:flutter/material.dart';
import '../widgets/logo.dart';
import 'conference_list.dart';
import 'forgot_password.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
              const SizedBox(height: 20),
              const CircleAvatar(radius: 80, backgroundImage: NetworkImage('https://img.freepik.com/free-vector/login-concept-illustration_114360-739.jpg')),
              const SizedBox(height: 20),
              const Text("Login Now", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const Text("Please enter the Details below to continue", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 30),
              TextFormField(
                decoration: const InputDecoration(labelText: "Enter your Email", prefixIcon: Icon(Icons.email_outlined)),
                validator: (v) => (v == null || !v.contains('@')) ? "Require a valid email" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(labelText: "Enter your Password", prefixIcon: Icon(Icons.lock_outline)),
                validator: (v) => (v == null || v.length < 4) ? "Password required" : null,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen())), child: const Text("Forgot Password?", style: TextStyle(color: Color(0xFFFF5252)))),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () { if(_formKey.currentState!.validate()) Navigator.push(context, MaterialPageRoute(builder: (_) => const ConferenceListScreen())); },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF5252), minimumSize: const Size(double.infinity, 50)),
                child: const Text("Login", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}