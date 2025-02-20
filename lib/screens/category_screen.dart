import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../constants/constants.dart';
class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {

  final Map<String, List<String>> mistakeCategories = {
    "Cognitive Mistakes": [
      "Misunderstanding",
      "Assumption Error",
      "Lack of Attention to Detail",
      "Overconfidence"
    ],
    "Procedural Mistakes": [
      "Skipping Steps",
      "Miscommunication",
      "Technical Mistake",
      "Time Mismanagement"
    ],
    "Emotional Mistakes": [
      "Impulsivity",
      "Fear of Failure",
      "Overreaction",
      "Ignoring Feedback"
    ],
    "Social & Interpersonal Mistakes": [
      "Lack of Empathy",
      "Speaking Without Thinking",
      "Trusting the Wrong Person",
      "Poor Conflict Resolution"
    ],
    "Ethical & Moral Mistakes": [
      "Dishonesty",
      "Breaking Commitments",
      "Unethical Decision-Making"
    ],
    "Learning & Growth Mistakes": [
      "Not Asking for Help",
      "Resisting Change",
      "Not Reviewing Past Mistakes"
    ],
  };

  String? selectedCategory;
  String? selectedSubCategory;

  final Map<String, IconData> categoryIcons = {
    "Cognitive Mistakes": Icons.psychology,
    "Procedural Mistakes": Icons.settings,
    "Emotional Mistakes": Icons.favorite,
    "Social & Interpersonal Mistakes": Icons.group,
    "Ethical & Moral Mistakes": Icons.balance,
    "Learning & Growth Mistakes": Icons.school,
  };

  Map<String, bool> expandedState = {};

  @override
  void initState() {
    super.initState();
    for (var category in mistakeCategories.keys) {
      expandedState[category] = false;
    }
  }

  void toggleExpansion(String category) {
    setState(() {
      expandedState[category] = !expandedState[category]!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xFFF7E739),
        appBar: AppBar(
          scrolledUnderElevation: 0,
          elevation: 0,
          backgroundColor:Color(0xFFF7E739),
          automaticallyImplyLeading: false,
          centerTitle:true,
          title: Text("Categories", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30,color: purpleColor),),),
        body:  Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: StaggeredGrid.count(
              crossAxisCount: 2, // Two columns
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: mistakeCategories.keys.map((category) {
                bool isExpanded = expandedState[category] ?? false;
                return GestureDetector(
                  onTap: () => toggleExpansion(category),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.shade300,
                          Colors.purple.shade400,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(categoryIcons[category], color: Colors.white, size: 32),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                category,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Icon(
                              isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                              color: Colors.white,
                            ),
                          ],
                        ),
                        AnimatedSwitcher(
                          duration: Duration(milliseconds: 300),
                          child: isExpanded
                              ? Column(
                            key: ValueKey(category),
                            children: mistakeCategories[category]!.map((sub) {
                              return ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  sub,
                                  style: TextStyle(color: Colors.white70),
                                ),
                                leading: Icon(Icons.check_circle, color: Colors.white54),
                                onTap: () {
                                  setState(() {
                                    selectedCategory = sub;
                                  });

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text("Selected: $sub"),
                                        duration: Duration(seconds: 2)),
                                  );
                                },
                              );
                            }).toList(),
                          )
                              : SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
