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
        child: Stack(
          children:[
            Column(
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
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Wrap(
                      children: [Text("How's your day going? ${'\n'}"
                          "Let us help you keep track of your${'\n'}"
                          "progress and learn from the past"
                          ,style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 26,
                          color: Color(0xFF2B2D42)
                        ),
                      ),]
                    ),
                  ),
                ],
              ),
          ],
        )
        ),
      );
  }
}
