import 'package:campus_connect/pages/bottom_screens/complaints_screen_page.dart';
import 'package:campus_connect/pages/bottom_screens/home_screen_page.dart';
import 'package:campus_connect/pages/bottom_screens/message_screen_page.dart';
import 'package:campus_connect/pages/bottom_screens/profile_screen_page.dart';
import 'package:campus_connect/pages/bottom_screens/saved_screen_page.dart';
import 'package:campus_connect/theme/theme_data.dart';
import 'package:flutter/material.dart';

class DashboardScreenPage extends StatefulWidget {
  const DashboardScreenPage({super.key});

  @override
  State<DashboardScreenPage> createState() => _DashboardScreenPageState();
}

class _DashboardScreenPageState extends State<DashboardScreenPage> {
  int _selectedIndex = 0;

  final Color _brandBlue = const Color(0xFF1565C0);
  final Color _pageBg = appPageBackgroundColor;

  final List<Widget> _lstBottomScreen = const [
    HomeScreenPage(),
    SavedScreenPage(),
    MessageScreenPage(),
    ComplaintsScreenPage(),
    ProfileScreenPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      body: _lstBottomScreen[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE5E7EB), width: 1)),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          currentIndex: _selectedIndex,
          selectedItemColor: _brandBlue,
          unselectedItemColor: const Color(0xFF6B7280),
          selectedFontSize: 11,
          unselectedFontSize: 11,
          selectedLabelStyle: const TextStyle(
            fontFamily: 'PlusJakartaSansSemiBold',
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: 'PlusJakartaSansMedium',
            fontWeight: FontWeight.w500,
          ),
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite),
              label: 'Saved',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline),
              activeIcon: Icon(Icons.chat_bubble),
              label: 'Message',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.warning_amber_rounded),
              activeIcon: Icon(Icons.warning_rounded),
              label: 'Complaints',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
