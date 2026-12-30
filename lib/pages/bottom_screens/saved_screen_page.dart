import 'package:flutter/material.dart';

class SavedScreenPage extends StatelessWidget {
  const SavedScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text(
          'Saved Items',
          style: TextStyle(
            fontFamily: 'PlusJakartaSansSemiBold',
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
      ),
    );
  }
}
