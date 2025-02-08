import 'package:flutter/material.dart';
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          color: Color(0xFF2B2D42),
          child: Text("You will see your categories here"),
        ),
      ),
    );
  }
}
