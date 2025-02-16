import 'package:flutter/material.dart';

class LearningScreen extends StatefulWidget {
  const LearningScreen({super.key});

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFFF7E739),
      // body: Center(
      //   child: Padding(
      //     padding: const EdgeInsets.all(20.0),
      //     child: Container(
      //       height: 50,
      //       decoration: BoxDecoration(
      //           color: Color(0xFF2B2D42),
      //           borderRadius: BorderRadius.circular(25)
      //       ),
      //       width: double.infinity, // Make it as wide as the screen
      //       padding: EdgeInsets.symmetric(horizontal: 25),
      //       child: Center(
      //         child: Text(
      //           "You can create your learnings here",
      //           style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFF7F7F9)),
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
      body: Form(
        key: formKey,
          child: Padding(padding: EdgeInsets.all(8.0),
          child: Column(

          ),
          )),
    );
  }
}
