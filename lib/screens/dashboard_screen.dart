import 'package:flutter/material.dart';
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFFF7E739),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            height: 50,
            decoration: BoxDecoration(
                color: Color(0xFF2B2D42),
                borderRadius: BorderRadius.circular(25)
            ),
            width: double.infinity, // Make it as wide as the screen
            padding: EdgeInsets.symmetric(horizontal: 25),
            child: Center(
              child: Text(
                "Here you can track things",
                style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFF7F7F9)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
