import 'package:flutter/material.dart';
import 'package:khud/components/alert_component.dart';
import 'package:khud/constants/constants.dart';
class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() => _AlertScreenState();
}

class _AlertScreenState extends State<AlertScreen> {
  final bool isAlerts = true;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          scrolledUnderElevation: 0,
          elevation: 0,
          backgroundColor:Color(0xFFF7E739),
          automaticallyImplyLeading: false,
          centerTitle:true,
          title: Text("Alerts", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30,color: purpleColor),),),
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xFFF7E739),
        body: isAlerts? SingleChildScrollView(
          physics: BouncingScrollPhysics(),
            child: Column(
          children: [
          AlertComponent(),
          AlertComponent(),
          AlertComponent(),
          AlertComponent(),
          AlertComponent(),
          AlertComponent(),
          AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
            AlertComponent(),
        ],))
            :
        Center(
          child: Padding(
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
                  "You will see your upcoming alerts here",
                  style: TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFF7F7F9)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
