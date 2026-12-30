import 'package:flutter/material.dart';

class MessageScreenPage extends StatelessWidget {
  const MessageScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text(
          'Messages',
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
