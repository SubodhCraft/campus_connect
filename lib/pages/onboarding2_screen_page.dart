import 'package:campus_connect/pages/onboarding3_screen_page.dart';
import 'package:campus_connect/pages/sign_in_screen_page.dart';
import 'package:campus_connect/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

//import 'package:material_ui/material_ui.dart';

class Onboarding2ScreenPage extends StatelessWidget {
  const new({super.key});

  //colors
  final Color _brandBlue = const Color(0xFF1565C0);
  final Color _buttonNavy = const Color(0xFF284266);
  final _gap = const SizedBox(height: 8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/campus_connect_logo.jpeg',
                        width: 48,
                        height: 48,
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        "CampusConnect",
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSansBold',
                          fontSize: 22,
                          fontWeight: .bold,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignInScreenPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Skip",
                      style: TextStyle(fontSize: 17, color: Color(0xFF1A1A1A)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),

              //illustration
              Image.asset(
                'assets/images/onboarding2.jpeg',
                height: 220,
                width: double.infinity,
              ),
              const SizedBox(height: 30),

              //title
              Text(
                "MAKE YOUR CAMPUS BETTER",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSansBold',
                  fontSize: 13,
                  fontWeight: .bold,
                  letterSpacing: 1.2,
                  color: _brandBlue,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Something Needs Attention?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSansBold',
                  fontSize: 28,
                  fontWeight: .bold,
                  color: _brandBlue,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                "Report issues related to classrooms, facilities, maintenance, and campus cleanliness.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.45,
                  color: Color(0xFF222222),
                ),
              ),
              const SizedBox(height: 150),

              //page indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD6D3CE),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 44,
                    height: 12,
                    decoration: BoxDecoration(
                      color: _brandBlue,
                      borderRadius: .circular(10),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD6D3CE),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 44),

              //next button
              MyButtonWidget(
                text: "Next",
                color: _buttonNavy,
                showArrow: true,
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Onboarding3ScreenPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              //footer text
              Text(
                "Exclusively for the Softwarica community",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: _brandBlue),
              ),
              _gap,
            ],
          ),
        ),
      ),
    );
  }
}
