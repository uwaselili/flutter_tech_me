import 'package:flutter/material.dart';
import '../widgets/logo.dart';
import 'meeting_register.dart';

class ConferenceDetailScreen extends StatelessWidget {
  const ConferenceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, centerTitle: true, title: const Text("Conference Detail", style: TextStyle(color: Colors.black))),
      body: Center(
        child: Container(
          width: 340,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(20)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TechMeLogo(),
              const SizedBox(height: 10),
              Image.network("https://img.freepik.com/free-photo/people-taking-part-high-protocol-event_23-2150951431.jpg", fit: BoxFit.cover),
              const SizedBox(height: 15),
              const Text("Title: Cybersecurity", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 18)),
              const Text("Place: Convetion center"),
              const Text("Date: 10/10/2020-11/10/2020"),
              const Text("Speacker(s): john", style: TextStyle(color: Colors.blue)),
              const SizedBox(height: 5),
              const Text("Entre Fee: 500 Frw", style: TextStyle(color: Colors.orange, fontSize: 20, fontWeight: FontWeight.bold)),
              const Text("Schedule: 2-4 PM"),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MeetingRegisterScreen())),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF5252), minimumSize: const Size(180, 45)),
                child: const Text("Attend", style: TextStyle(color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }
}