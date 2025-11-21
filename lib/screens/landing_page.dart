import 'dart:async';
import 'package:flutter/material.dart';
import '../CommitmentPage.dart';
import '../GoalsPage.dart';
import '../DiaryPage.dart';
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int photoNumber = 1;
  late Timer timer;
  final int totalPhotos = 14;

  @override
  void initState() {
    super.initState();

    // Auto photo change every 2 seconds
    timer = Timer.periodic(const Duration(seconds: 2), (Timer t) {
      setState(() {
        photoNumber = (photoNumber % totalPhotos) + 1;
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF005F5F),

      appBar: AppBar(
        elevation: 8,
        backgroundColor: Colors.blue.shade900,
        centerTitle: true,
        title: const Text(
          "MY IDENTITY",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 25),

            // ---------------- PROFILE SECTION ----------------
            Center(
              child: Column(
                children: [
                  // glowing profile
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.4),
                          blurRadius: 25,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 75,
                      backgroundImage: AssetImage(
                        'images/ratan$photoNumber.png',
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // NAME TEXT – gradient & bold
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Colors.white, Color(0xFFB2F5EA), Colors.white],
                    ).createShader(bounds),
                    child: const Text(
                      'Ratan Patra',
                      style: TextStyle(
                        fontFamily: 'Pacifico',
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                        color: Colors.white, // required for ShaderMask
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // DESIGNATION – modern sleek style
                  Text(
                    'SOFTWARE DEVELOPER',
                    style: TextStyle(
                      letterSpacing: 3,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.teal.shade100,
                      shadows: [
                        const Shadow(
                          blurRadius: 6,
                          color: Colors.black45,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),
                  SizedBox(
                    height: 18,
                    width: 180,
                    child: Divider(color: Colors.teal.shade100),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 45),

            // ---------------- DAILY COMMITMENT BUTTON ----------------
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CommitmentPage()),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.15),
                          Colors.white.withOpacity(0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white54, width: 1.8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.tealAccent.withOpacity(0.2),
                          blurRadius: 18,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      size: 105,
                      color: Colors.greenAccent,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "MY DAILY COMMITMENT",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                      shadows: [
                        Shadow(
                          blurRadius: 10,
                          color: Colors.black54,
                          offset: Offset(2, 3),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ---------------- MY GOALS BUTTON ----------------
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => GoalsPage()),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.15),
                          Colors.white.withOpacity(0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white54, width: 1.8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.yellowAccent.withOpacity(0.2),
                          blurRadius: 20,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.flag,
                      size: 105,
                      color: Colors.yellowAccent,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "MY GOALS",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                      shadows: [
                        Shadow(
                          blurRadius: 10,
                          color: Colors.black54,
                          offset: Offset(2, 3),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            // ---------------- MY DIARY BUTTON ----------------
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DiaryPage()),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.15),
                          Colors.white.withOpacity(0.05),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white54, width: 1.8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pinkAccent.withOpacity(0.25),
                          blurRadius: 20,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.book,
                      size: 105,
                      color: Colors.pinkAccent,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "MY DIARY",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                      shadows: [
                        Shadow(
                          blurRadius: 10,
                          color: Colors.black54,
                          offset: Offset(2, 3),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
