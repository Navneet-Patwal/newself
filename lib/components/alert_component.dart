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
  final TextStyle styles = TextStyle(color: Color(0xFFF7F7F9),);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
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
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Spacer(),
                            IconButton(onPressed: (){Navigator.pop(context);},
                              icon: Icon(Icons.close_outlined,size: 40,color: Color(0xFFF7E739)))],
                        ),
                        //title,
                       Wrap(
                          children: [
                            Text("This is Title", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFF7F7F9)),),
                          ],
                        ),
                        //description,
                        Wrap(children: [
                          Text("This is the description it can be long enough fo r the user so that he can "
                              "type anything and can read it later but not big because currently i don't have money "
                              "for database", style: styles,)
                        ],),

                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: Row(
                            children: [
                              //set date
                              Text("Alert created on 21-03-25", style: styles,),
                              //alert date
                              Spacer(),
                              Text("Alert will notify on 22-03-25", style: styles,),
                            ],
                          ),
                        ),
                        //alert time
                        Text("Alert time is 11:02AM", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFFF7F7F9)),),
                        Spacer(),
                        Row(
                          children: [
                            Spacer(),
                           Padding(
                             padding: EdgeInsets.all(12.0),
                             child: ElevatedButton(onPressed: (){
                               FocusScope.of(context).unfocus();
                               Navigator.pop(context);
                               MyBar.showSnackBar("Alert is deleted", context);
                             },
                               style: ElevatedButton.styleFrom(backgroundColor:Colors.yellowAccent,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                               child: Icon(Icons.delete, color: Color(0xFF2B2D42),size: 24,),
                             ),
                           )
                          ],
                        )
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
            // height: MediaQuery.of(context).size
            // .height*0.8,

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
