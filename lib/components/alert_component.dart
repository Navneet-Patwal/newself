import 'package:flutter/material.dart';
import 'package:khud/models/snackbar_model.dart';

class AlertComponent extends StatefulWidget {
  const AlertComponent({super.key});

  @override
  State<AlertComponent> createState() => _AlertComponentState();
}

class _AlertComponentState extends State<AlertComponent> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Container(
          width: double.infinity,
          height: 60,
          decoration: BoxDecoration(
            color: Color(0xFF2B2D42),
            borderRadius: BorderRadius.circular(5)
          ),
          child: Row(
            children: [
              //date
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color:Color(0xFFF7F7F9),
                  ),
                  child: Column(
                    children: [Text("21${'\n'}FRI",style: TextStyle(fontWeight: FontWeight.bold),),],
                  ),
                ),
              ),            //title
              //desc
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [Text("Its that time..${'\n'}It happened when it ", style: TextStyle(color: Color(0xFFF7F7F9)),)],
                ),
              ),
              Spacer(),
              //button1
              IconButton(
                style: IconButton.styleFrom(
                ),
                  onPressed: (){
                    MyBar.showSnackBar("edit got clicked", context);
                  },
                  icon: Icon(Icons.more_horiz_sharp, size: 36,color: Color(0xFFF7F7F9),)),
              //button2
              IconButton(onPressed: (){
                MyBar.showSnackBar("bell icon clicked", context);
              }, icon: Icon(Icons.notifications_none_rounded, size: 36,color: Color(0xFFF7F7F9))),
            ],
          ),
        ),
      ),
    );
  }
}
