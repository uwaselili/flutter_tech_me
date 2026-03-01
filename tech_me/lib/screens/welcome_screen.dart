import 'package:flutter/material.dart';
import '../widgets/logo.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const TechMeLogo(),
              const SizedBox(height: 40),
              
              // Updated Circle Section with Online Image
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFF5F5F5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://www.google.com/imgres?q=entertainment%20logo&imgurl=https%3A%2F%2Fdrawlogov1.s3.amazonaws.com%2Fmedia%2Fentertainment-logo-design.png&imgrefurl=https%3A%2F%2Fdrawlogo.org%2Flogos%2Fentertainment%3Fsrsltid%3DAfmBOor_3WSe8Im2At6PgcCxqUdkQfInLuKJEugTgTF71NV55sS8C6-I&docid=7i1JEElrb6SA8M&tbnid=YUsekKIDSpaWTM&vet=12ahUKEwihuKqj-v6SAxX1zAIHHZH4LDQQnPAOegQILxAB..i&w=500&h=300&hcb=2&ved=2ahUKEwihuKqj-v6SAxX1zAIHHZH4LDQQnPAOegQILxAB',
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(child: CircularProgressIndicator(color: Color(0xFFFF5252)));
                    },
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.account_circle,
                      size: 150,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              const Text(
                "TechMe",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Accelerating Tech With Confidence\nAfrican Nations Conference",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterScreen()),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF5252),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Get Started",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account?"),
                  TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(color: Color(0xFFFF5252)),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}