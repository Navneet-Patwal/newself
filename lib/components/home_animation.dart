import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeAnimation extends StatefulWidget {
  const HomeAnimation({super.key});

  @override
  State<HomeAnimation> createState() => _HomeAnimationState();
}

class _HomeAnimationState extends State<HomeAnimation> with SingleTickerProviderStateMixin {
  bool showFirstAnimation = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 10000), () {
      if (mounted) {
        setState(() {
          showFirstAnimation = false;
        });
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return
      SizedBox(
        height: 300,
        width: MediaQuery.of(context).size.width*0.9,
        child: Lottie.asset(
          showFirstAnimation?
            'assets/home_animation.json':
              'assets/home_animation_trimmed.json',
            reverse: true
          ),
      ) ;
  }


}



