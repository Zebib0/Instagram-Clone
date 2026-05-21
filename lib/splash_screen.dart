import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'home.dart'; // Import your home screen or main screen

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to the home screen after a 3-second delay
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Home()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Set the background color of the splash screen
      body: Center(
        child: Icon(
          CupertinoIcons.camera, // Use a valid Cupertino icon
          color: Colors.grey,
          size: 100.0, // Adjust icon size as per your preference
        ),
      ),
    );
  }
}
