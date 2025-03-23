import 'dart:async';
import 'package:flutter/material.dart';
import 'package:khud/appwrite/auth_api.dart';
import 'package:khud/bottomNavBar/bottom_nav_bar.dart';
import 'package:khud/screens/authscreens/get_started_screen.dart';

import '../constants/constants.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initTimer(){
    Timer(Duration(milliseconds: 2800 ),() async {
      await checkActivatedSession();
      if(!mounted) return;
      if(isLoggedIN)
      {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=> BottomNavBar()));
      }
      else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=> GetStartedScreen()));
      }
    });
  }

  @override
  void initState() {
     initTimer();
    super.initState();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7E739),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset("assets/logo.png",height: 300,),
            ),            const Text("New Self",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 26,
              letterSpacing: 2,
              color: Color(0xFF2B2D42)
            ),)
          ],
        ),
      ),
    );
  }
}
