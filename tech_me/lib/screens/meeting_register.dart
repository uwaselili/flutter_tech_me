import 'package:flutter/material.dart';
import '../widgets/logo.dart';

class MeetingRegisterScreen extends StatefulWidget {
  const MeetingRegisterScreen({super.key});
  @override
  State<MeetingRegisterScreen> createState() => _MeetingRegisterScreenState();
}

class _MeetingRegisterScreenState extends State<MeetingRegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 40),
              const TechMeLogo(),
              const SizedBox(height: 20),
              const Text("Meeting Register", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Text("Cybersecurty", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              _field("CA", Icons.person),
              _field("Email", Icons.email),
              _field("Location", Icons.location_on),
              _field("Phone number", Icons.phone),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () { if(_formKey.currentState!.validate()) Navigator.pop(context); },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF5252), minimumSize: const Size(200, 50)),
                child: const Text("Register", style: TextStyle(color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String hint, IconData icon) {
    return TextFormField(
      decoration: InputDecoration(hintText: hint, suffixIcon: Icon(icon)),
      validator: (v) => (v == null || v.isEmpty) ? "Required" : null,
    );
  }
}