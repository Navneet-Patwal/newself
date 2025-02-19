import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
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
  final TextEditingController _dateTimeController = TextEditingController();

  void submitForm() {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      // Show success message
      setState(() {
        _dateTimeController.text="";
        formKey.currentState!.reset();
      });
      MyBar.showSnackBar("Submitted Successfully", context);
    } else {
      MyBar.showSnackBar("An error occurred", context);
    }
  }

  // Function to show date picker
  Future<void> _pickDate(BuildContext context) async{
    // Step 1: Pick a Date
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate == null || !context.mounted) return; // Ensure context is still valid

    // Get the current time and add 2 minutes
    DateTime now = DateTime.now();
    DateTime minAllowedTime = now.add(Duration(minutes: 2));

    // Convert minAllowedTime to TimeOfDay
    TimeOfDay minTime = TimeOfDay(hour: minAllowedTime.hour, minute: minAllowedTime.minute);

    // Step 2: Pick a Time
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(), // Default time
    );

    if (pickedTime == null || !context.mounted) return; // Ensure context is still valid

    // Convert pickedTime & minTime to minutes for easy comparison
    int pickedMinutes = pickedTime.hour * 60 + pickedTime.minute;
    int minMinutes = minTime.hour * 60 + minTime.minute;

    // Check if selected time is before minAllowedTime
    if (pickedMinutes < minMinutes) {
      // Show error message
      MyBar.showSnackBar("Please select a time after ${minTime.format(context)}", context);
      return; // Stop execution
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

    // Update UI safely
    if (context.mounted) {
      setState(() {
        _dateTimeController.text = formattedDateTime;
      });
    }

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
          child: Column(
            children: [
              AnimationCreator(aniComponent: 'learning'),
              Form(
                  key: formKey,
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Column(
                      children: [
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
                                _pickDate(context), // Opens date picker
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Spacer(),
                              ElevatedButton(
                                onPressed: submitForm,
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: purpleColor,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8))),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.upcoming,
                                      color: yellowColor,
                                      size: 24,
                                    ),
                                    Text(
                                      "Save",
                                      style:
                                          TextStyle(color: Color(0xFFF7E739)),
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
