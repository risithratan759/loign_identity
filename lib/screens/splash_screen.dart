import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_card/screens/landing_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF004F4F),
      body: Center(
        child: Lottie.asset(
          'assets/splash.json',
          width: 260,
          height: 260,
        ),
      ),
    );
  }
}
