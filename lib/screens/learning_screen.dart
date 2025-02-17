import 'package:flutter/material.dart';
import 'package:khud/components/animation_creator.dart';
import 'package:khud/constants/constants.dart';
import 'package:khud/models/snackbar_model.dart';


class LearningScreen extends StatefulWidget {
  const LearningScreen({super.key});

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String? title;
  String? description;
  DateTime? alertCreatedDate;
  DateTime? alertDate;

  void submitForm(){
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      // Show success message
      MyBar.showSnackBar("Submitted Successfully", context);
    } else {
      MyBar.showSnackBar("An error occurred", context);
    }
  }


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
          title: Text("Create Learning",
            style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30,color: purpleColor),),),
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xFFF7E739),
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              AnimationCreator(aniComponent: 'learning'),
              Form(
                key: formKey,
                  child: Padding(padding: EdgeInsets.all(8.0),
                  child: Column(
                     children: [
                  Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: purpleColor
                    ),
                  color: Colors.transparent,
                      borderRadius: BorderRadius.all(Radius.circular(12))
                  ),
                    padding: const EdgeInsets.all(4),
                    margin: const EdgeInsets.all(10),
                    child:  TextFormField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        labelText: "Title",
                        labelStyle: const TextStyle(color: purpleColor,fontWeight: FontWeight.bold,fontSize: 16),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter the title";
                        }
                        return null;
                      },
                      onSaved: (value) => title = value,
                    ),
                  ),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(
                        color: purpleColor
                    ),
                    color: Colors.transparent,
                    borderRadius: BorderRadius.all(Radius.circular(12))
                ),
                padding: const EdgeInsets.all(4),
                margin: const EdgeInsets.all(10),
               child: TextFormField(
                   decoration: InputDecoration(
                     border: InputBorder.none,
                     labelText: "Description",
                     alignLabelWithHint: true,
                     labelStyle: const TextStyle(color: purpleColor,fontWeight: FontWeight.bold,fontSize: 14),
                   ),
                 minLines: 5,
                 maxLines: null,
                 keyboardType: TextInputType.multiline,
                 validator: (value) {
                   if (value == null || value.isEmpty) {
                     return "Please enter description";
                   }
                   return null;
                 },
                 onSaved: (value) => description = value,
               ),
              ),


                       Padding(
                         padding: const EdgeInsets.all(8.0),
                         child: Row(
                           children: [
                             Spacer(),
                             ElevatedButton(onPressed: submitForm,
                                 style: ElevatedButton.styleFrom(
                                     backgroundColor:purpleColor,
                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                                 child: Column(
                                   children: [
                                     Icon(Icons.upcoming, color: yellowColor,size: 24,),
                                     Text("Save",style: TextStyle(color: Color(0xFFF7E739)),)
                                   ],
                                 ),
                                 ),
                           ],
                         ),
                       )
                     ],
                  ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
