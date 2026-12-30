import 'dart:async';

import 'package:campus_connect/pages/onboarding1_screen_page.dart';
import 'package:flutter/material.dart';
//import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class SplashScreenPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Onboarding1ScreenPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/campus_connect_logo.jpeg',
                    width: 240,
                    height: 240,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "CampusConnect",
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSansSemiBold',
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF000000),
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Connect. Exchange. Improve your campus.",
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSansRegular',
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF000000),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.only(bottom: 24),
              child: Text(
                "Exclusively for the Softwarica community",
                style: TextStyle(
                  fontFamily: 'PlusJakartaSansRegular',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF1976D2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
