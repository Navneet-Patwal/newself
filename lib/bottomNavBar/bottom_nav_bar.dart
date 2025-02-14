import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:khud/screens/alert_screen.dart';
import 'package:khud/screens/category_screen.dart';
import 'package:khud/screens/dashboard_screen.dart';
import 'package:khud/screens/home_screen.dart';
import '../models/snackbar_model.dart';
import '../screens/learning_screen.dart';


class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});
  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  DateTime? currentBackPressTime;
  Future<bool> _onWillPop() async{
    DateTime now = DateTime.now();
    if(currentBackPressTime == null || now.difference(currentBackPressTime!)> Duration(seconds: 2)){
      currentBackPressTime = now;
      MyBar.showSnackBar("Press again to exit", context);
      return false;
    }
    return true;
  }

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  //final ValueNotifier<bool> _backPressAllowed = ValueNotifier(false);

  int currentIndex = 0;
  List<Widget> pages = [const HomeScreen(), const CategoryScreen(),const LearningScreen(),const AlertScreen(), const DashboardScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    WidgetsBinding.instance.addPostFrameCallback((_){
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
          systemNavigationBarColor: Color(0xFF2B2D42),
          systemNavigationBarIconBrightness: Brightness.dark
      ));
    });


    return PopScope(
      canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result ) async{
        if(didPop){
          return;
        }
        final bool shouldPop = await _onWillPop();
        if(shouldPop){
          exit(0);
        }
        },
        child: Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar:Theme(
        data: Theme.of(context).copyWith(
          splashColor: Color(0xFFF7E733).withAlpha(70),

        ),
        child:  BottomNavigationBar(items: [
          BottomNavigationBarItem(icon: Icon(currentIndex==0?Icons.home:Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(currentIndex==1?Icons.dashboard_rounded:Icons.dashboard_outlined), label: "Category"),
          BottomNavigationBarItem(icon: Icon(currentIndex==2 ? Icons.add_box_sharp:Icons.add_box_outlined), label: "Create"),
          BottomNavigationBarItem(icon: Icon(currentIndex==3?Icons.notifications:Icons.notifications_none), label: "Alert"),
          BottomNavigationBarItem(icon: Icon(currentIndex==4?Icons.person_2:Icons.person_2_outlined), label: "Dashboard")
        ],
          type: BottomNavigationBarType.fixed,
          backgroundColor: Color(0xFF2B2D42),
          unselectedItemColor: Color(0xFFF7F7F9),
          selectedItemColor: Color(0xFFF7E733),
          currentIndex: currentIndex,
          onTap: (index){
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    )

    );
  }
}
