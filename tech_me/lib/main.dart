import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

void main() => runApp(const TechMeApp());

class TechMeApp extends StatelessWidget {
  const TechMeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TechMe',
      theme: ThemeData(
        primaryColor: const Color(0xFFFF5252), // Signature Red/Coral
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      home: const WelcomeScreen(),
    );
  }
}