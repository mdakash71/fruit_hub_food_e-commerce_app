import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fruit_hub/screen/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const WelcomeScreen()),
      );
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 303,
            bottom: 303,
            left: 96,
            right: 96,
            child: Image.asset("assets/images/Splash_Screen_logo.png"),
          ),
        ],
      ),
    );
  }
}
