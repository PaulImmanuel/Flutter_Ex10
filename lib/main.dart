import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dashboard_screen.dart'; // We will create this file next

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LoginScreen(),
  ));
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? errorMsg;

  Future<void> _login() async {
    try {
      // 1. Look for a user with the matching email
      final snap = await FirebaseFirestore.instance
          .collection('users') // Check the 'users' collection
          .where('email', isEqualTo: _email.text.trim())
          .limit(1)
          .get();

      // 2. Check if any document was found
      if (snap.docs.isEmpty) {
        // No user found with that email
        setState(() => errorMsg = "Invalid email or password");
        return;
      }

      // 3. A user was found, get their data
      final user = snap.docs.first.data();

      // 4. Check if the password matches
      if (user['password'] == _password.text.trim()) {
        // SUCCESS!
        // Navigate to the next screen, replacing the login screen
        // We also pass the user's name to the next screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DashboardScreen(userName: user['name']),
          ),
        );
      } else {
        // Password was incorrect
        setState(() => errorMsg = "Invalid email or password");
      }
    } catch (e) {
      setState(() => errorMsg = "Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Educational App Login'), // Themed title
        backgroundColor: Colors.blue, // Themed color
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Using a built-in icon instead of a network image
            const Icon(
              Icons.school, // Education-themed icon
              size: 100,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _email,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _password,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _login,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(45),
                backgroundColor: Colors.blue, // Themed color
                foregroundColor: Colors.white,
              ),
              child: const Text('Login'),
            ),
            if (errorMsg != null) ...[
              const SizedBox(height: 10),
              Text(errorMsg!, style: const TextStyle(color: Colors.red)),
            ],
          ],
        ),
      ),
    );
  }
}