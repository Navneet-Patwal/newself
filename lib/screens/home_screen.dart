import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:khud/components/animation_creator.dart';
import 'package:khud/components/search_bar.dart';
import 'package:khud/constants/constants.dart';

import '../appwrite/auth_api.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFFF7E739),
      body: SafeArea(
        child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [Text("Hi!${'\n'}Navneet Patwal",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: purpleColor
                  ),),
                ],),
              ),
              SearchBarWidget(text:"search"),
             AnimationCreator( aniComponent: 'home',),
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
                padding: const EdgeInsets.all(8.0),
                child: Wrap(
                  children: [Text("How's your day going? ${'\n'}"
                      "Let us help you keep track of your "
                      "progress and learn from the past"
                      ,style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 26,
                      color: purpleColor
                    ),
                  ),]
                ),
              ),
            ],
          )
        ),
      );
  }
}
