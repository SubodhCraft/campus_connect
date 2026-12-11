import 'package:campus_connect/pages/splash_screen_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class campus_connect extends StatelessWidget {
  const campus_connect({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenPage(),
    );
  }
}
