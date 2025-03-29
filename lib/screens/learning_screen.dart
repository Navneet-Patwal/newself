import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:khud/appwrite/auth_api.dart';
import 'package:khud/components/animation_creator.dart';
import 'package:khud/constants/constants.dart';
import 'package:khud/models/snackbar_model.dart';
import 'package:khud/notifications/notification.dart';

import '../components/category_selector.dart';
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
  final TextEditingController _dateTimeController = TextEditingController();
  String? selectedCategory;
  String? selectedSubCategory;


  void onCategoryChanged(String category, String subCategory) {
    setState(() {
      selectedCategory = category;
      selectedSubCategory = subCategory;
    });
  }

  void submitForm() async {

    if(_dateTimeController.text.isEmpty){
      MyBar.showSnackBar("Please select alert date and time", context);
      return;
    }

    if (formKey.currentState!.validate() && _dateTimeController.text!="") {
      formKey.currentState!.save();
      bool res = await saveMistake(title, description, alertDate,selectedCategory,selectedSubCategory);
       if(res) {
         if(!mounted) return;
         //Confirmation before clearing the form
         // showDialog(
         //   context: context,
         //   builder: (BuildContext context) {
         //     return AlertDialog(
         //       backgroundColor: purpleColor,
         //       contentTextStyle: TextStyle(color: Color(0xFFF7F7F9)),
         //       title: const Text("Success", style: TextStyle(color: Color(0xFFF7F7F9)),),
         //       content: const Text("Submitted Successfully! Do you want to add another entry?"),
         //       actions: [
         //         TextButton(
         //           onPressed: ()  {
         //             setState(() {
         //               formKey.currentState!.reset();
         //               _dateTimeController.clear();
         //               Navigator.pop(context);
         //             });
         //           },
         //           child: const Text("No",style: TextStyle(color: Color(0xFFF7F7F9))),
         //         ),
         //         TextButton(
         //           onPressed: () {
         //             setState(() {
         //               formKey.currentState!.reset();
         //               _dateTimeController.clear();
         //               Navigator.pop(context);
         //             });
         //           },
         //           child: const Text("Yes",style: TextStyle(color: Color(0xFFF7F7F9)),),
         //         ),
         //       ],
         //     );
         //   },
         // );

         //clear form

         setState(() {
           formKey.currentState!.reset();
           _dateTimeController.clear();
         });

         MyBar.showSnackBar("Submitted Successfully", context);
       }
    } else {
      MyBar.showSnackBar("An error occurred", context);
    }
  }

  // Function to show date picker
  Future<void> _pickDate(BuildContext context) async {
    DateTime now = DateTime.now();

    // Step 1: Pick a Date
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(2100),
    );

    if (pickedDate == null || !context.mounted) return; // Ensure context is valid

    // Step 2: Pick a Time
    TimeOfDay initialTime = TimeOfDay.now();
    if (pickedDate.isAfter(now)) {
      // If a future date is selected, allow any time
      initialTime = const TimeOfDay(hour: 8, minute: 0); // Default to 8:00 AM
    }

    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

    if (pickedTime == null || !context.mounted) return;

    // Restrict time only if it's today
    if (pickedDate.isAtSameMomentAs(DateTime(now.year, now.month, now.day))) {
      int pickedMinutes = pickedTime.hour * 60 + pickedTime.minute;
      int minMinutes = now.hour * 60 + now.minute + 2;

      if (pickedMinutes < minMinutes) {
        MyBar.showSnackBar(
            "Please select a time after ${TimeOfDay.fromDateTime(now.add(const Duration(minutes: 2))).format(context)}",
            context);
        setState(() {
          _dateTimeController.clear();
        });
        return;
      }
    }

    // Combine date and time
    DateTime selectedDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    // Format Date & Time
    String formattedDateTime = DateFormat("dd-MM-yyyy hh:mm a").format(selectedDateTime);

    setState(() {
      _dateTimeController.text = formattedDateTime;
      alertDate = selectedDateTime;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        elevation: 0,
        backgroundColor: Color(0xFFF7E739),
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          "Create Learning",
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 30, color: purpleColor),
        ),
      ),
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFFF7E739),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.only(top: 0),
          child: Column(
            children: [
              AnimationCreator(aniComponent: 'learning'),
              Form(
                  key: formKey,
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        //title
                        Container(
                          decoration: BoxDecoration(
                              border: Border.all(color: purpleColor),
                              color: purpleColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12))),
                          padding: const EdgeInsets.all(4),
                          margin: const EdgeInsets.all(10),
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              labelText: "Title",
                              labelStyle: const TextStyle(
                                  color: Color(0xFFF7F7F9),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                            style: TextStyle(color: Color(0xFFF7F7F9)),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter the title";
                              }
                              return null;
                            },
                            onSaved: (value) => title = value,
                          ),
                        ),
                        //description
                        Container(
                          decoration: BoxDecoration(
                              border: Border.all(color: purpleColor),
                              color: purpleColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12))),
                          padding: const EdgeInsets.all(4),
                          margin: const EdgeInsets.all(10),
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              labelText: "Description",
                              alignLabelWithHint: true,
                              labelStyle: const TextStyle(
                                  color: Color(0xFFF7F7F9),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14),
                            ),
                            style: TextStyle(color: Color(0xFFF7F7F9)),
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
                        //category selector
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              CategorySelector(onSelectionChanged: onCategoryChanged),
                            ],
                          ),
                        ),
                        //alert date
                        Container(
                          decoration: BoxDecoration(
                              border: Border.all(color: purpleColor),
                              color: purpleColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12))),
                          padding: const EdgeInsets.all(4),
                          margin: const EdgeInsets.all(10),
                          child: TextField(
                            controller: _dateTimeController,
                            decoration: InputDecoration(
                              labelText: "Select Alert Date",
                              labelStyle: const TextStyle(
                                  color: Color(0xFFF7F7F9),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14),
                              border: InputBorder.none,
                              suffixIcon: Icon(Icons.calendar_month_outlined,size: 40, color: Color(0xFFF7F7F9),),
                            ),
                            style: TextStyle(color: Color(0xFFF7F7F9)),
                            readOnly: true, // Prevents manual typing
                            onTap: () =>
                                _pickDate(context),
                            // Opens date picker
                          ),
                        ),
                        //save button
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Spacer(),
                              ElevatedButton(
                                onPressed: (){
                                  submitForm();
                                  NotiService().scheduleNotifications(
                                      title: title!, body: description!,
                                  alert:alertDate!
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: purpleColor,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8))),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.upcoming,
                                      color: whiteColor,
                                      size: 24,
                                    ),
                                    Text(
                                      "Save",
                                      style:
                                          TextStyle(color: whiteColor),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
