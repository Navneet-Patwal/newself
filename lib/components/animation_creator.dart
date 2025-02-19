import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AnimationCreator extends StatefulWidget {
  final String aniComponent;
  const AnimationCreator({super.key, required this.aniComponent});

  @override
  State<AnimationCreator> createState() => _AnimationCreatorState();
}

class _AnimationCreatorState extends State<AnimationCreator>
    with SingleTickerProviderStateMixin {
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
    return (widget.aniComponent == "home"
        ? SizedBox(
            height: 300,
            width: MediaQuery.of(context).size.width * 0.9,
            child: Lottie.asset(
                showFirstAnimation
                    ? 'assets/home_animation.json'
                    : 'assets/home_animation_trimmed.json',
                reverse: true),
          )
        : SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Lottie.asset('assets/create-animation.json'),
          ));
  }
}
