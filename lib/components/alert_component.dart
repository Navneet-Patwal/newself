import 'package:flutter/material.dart';
import 'package:khud/constants/constants.dart';
import 'package:khud/models/snackbar_model.dart';

class AlertComponent extends StatefulWidget {
  const AlertComponent({super.key});

  @override
  State<AlertComponent> createState() => _AlertComponentState();
}

class _AlertComponentState extends State<AlertComponent> {
  late bool isOn = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: InkWell(
        onTap: (){
          showModalBottomSheet(
              barrierColor: Colors.transparent,
              context: context,
              builder: (BuildContext context){
                return  Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: purpleColor,
                  ),
                  height: MediaQuery.of(context).size.height*0.5,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Spacer(),
                            IconButton(onPressed: (){Navigator.pop(context);},
                              icon: Icon(Icons.close_outlined,size: 40,color: Color(0xFFF7E739)))],
                        ),
                        //title,
                        //description,
                        //set date
                        //alert date
                        //alert time
                      ],
                    ),
                  ),
                );
              });
        },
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("21",style: TextStyle(fontWeight: FontWeight.bold),),
                        Text("FRI",style: TextStyle(fontWeight: FontWeight.bold),),
                      ],
                    ),
                  ),
                ),            //title
                //desc
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Exams.", style: TextStyle(color: Color(0xFFF7F7F9), fontSize: 16,fontWeight: FontWeight.bold),),
                      Text("It happened because of that.", style: TextStyle(color: Color(0xFFF7F7F9)),)],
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
                  setState(() {
                    isOn = !isOn;
                  });
                  MyBar.showSnackBar(isOn?"Alert Created":"Alert Snoozed", context);
                }, icon: Icon(isOn? Icons.notifications_none_rounded:Icons.notifications_paused, size: 36,color: Color(0xFFF7F7F9))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
