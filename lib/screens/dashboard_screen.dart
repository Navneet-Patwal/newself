import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:khud/appwrite/auth_api.dart';
import 'package:khud/constants/constants.dart';
import 'package:khud/screens/authscreens/get_started_screen.dart';
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xFFF7E739),
        body: Column(
          children: [
            const SizedBox(
              height: 100,
            ),
            FutureBuilder(
                future: getCurrentUser(), // Works for both public file and private file, for private files you need to be logged in
                builder: (context, snapshot) {
                  return snapshot.hasData && snapshot.data != null
                      ? ClipOval(
                      child: Image.memory(snapshot.data! as Uint8List, width: 80,height: 80,))
                      : CircularProgressIndicator();
                }
            ),
            Padding(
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
            ElevatedButton(onPressed: () async {
              await logOut();
              if(!isLoggedIN){
                if(!context.mounted) return;
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (c)=> GetStartedScreen()));
              }
            } , child: Text("logout")),
          ],
        ),
      ),
    );
  }
}
