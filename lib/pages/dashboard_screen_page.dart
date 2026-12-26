import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DashboardScreenPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
        child: Text(
          'Dashboard',
          style: TextStyle(
            fontSize: 18,
        )),
      )
    ));
  }
}
