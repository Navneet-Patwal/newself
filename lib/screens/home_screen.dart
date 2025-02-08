import 'package:flutter/material.dart';
import 'package:khud/components/home_animation.dart';
import 'package:khud/components/search_bar.dart';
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
      backgroundColor: Color(0xFFFFDE39),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [Text("Hi!${'\n'}Navneet Patwal",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold
                  ),),
                ],),
              ),
              SearchBarWidget(text:"search"),
              HomeAnimation(),
              Text("Hello how are you"),
              // SearchBarWidget(text:"text")
            ],
          ),
        ),
      ),
      );
  }
}
