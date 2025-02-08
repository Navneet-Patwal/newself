import 'package:flutter/material.dart';

class MyBar{
  static showSnackBar(String message, BuildContext context){
    final snackBar = SnackBar
      (content: Center(
        child: Text(message,
          style: const TextStyle(
              color: Color(0xFFF7F7F9),
              fontWeight: FontWeight.bold,
            fontSize: 16
          ),)),
      backgroundColor: Color(0xFF2B2D42),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      duration: const Duration(seconds: 3),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

}