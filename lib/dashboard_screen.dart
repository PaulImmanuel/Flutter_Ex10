// lib/dashboard_screen.dart

import 'package:flutter/material.dart';

// This screen is just like the original 'SecondScreen.dart'
class DashboardScreen extends StatelessWidget {
  final String userName;
  
  // It receives the userName when it's created
  const DashboardScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Video App Dashboard"), // Themed title
        centerTitle: true,
        backgroundColor: Colors.blue, // Themed color
      ),
      body: Center(
        child: Text(
          "Welcome, $userName!", // Displays the name we passed
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}