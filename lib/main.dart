import 'package:flutter/material.dart';
import 'package:instagram_clone/splash_screen.dart';
import 'Utils/colors.dart';
import 'dart:ui';
import 'Responsive/web_screen_layout.dart';
import 'Responsive/mobile_screen_layout.dart';
import 'Responsive/responsive_layout_screen.dart';

void main() {

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: mobileBackgroundColor,
      ),
      title: 'Instagram',
      home: SplashScreen(),
    );
  }
}