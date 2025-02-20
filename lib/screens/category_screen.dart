import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:khud/constants/constants.dart';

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

  final Map<String, Color> iconsColors = {
    "Cognitive Mistakes": Color(0xFF3F51B5),
    "Procedural Mistakes": Color(0xFF003366),
    "Emotional Mistakes": Color(0xFFFF4F58),
    "Social & Interpersonal Mistakes": Color(0xFF4DB6AC),
    "Ethical & Moral Mistakes": Color(0xFF1B5E20),
    "Learning & Growth Mistakes": Color(0xFF03A9F4),
  };

  final Map<String, IconData> categoryIcons = {
    "Cognitive Mistakes": Icons.psychology,
    "Procedural Mistakes": Icons.settings,
    "Emotional Mistakes": Icons.favorite,
    "Social & Interpersonal Mistakes": Icons.group,
    "Ethical & Moral Mistakes": Icons.balance,
    "Learning & Growth Mistakes": Icons.school,
  };

  Map<String, bool> expandedState = {};
  Set<String> selectedSubCategories = {}; // Track selected subcategories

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

  void toggleSubCategory(String subCategory) {
    setState(() {
      if (selectedSubCategories.contains(subCategory)) {
        selectedSubCategories.remove(subCategory);
      } else {
        selectedSubCategories.add(subCategory);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFFF7E739),
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          elevation: 0,
          backgroundColor: Color(0xFFF7E739),
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: Text(
            "Categories",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30, color: purpleColor),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: StaggeredGrid.count(
              crossAxisCount: 2,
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
                      color: Color(0xFFF5E6C4),
                    ),
                    child: Column(
                      children: [
                        Icon(categoryIcons[category], color: iconsColors[category], size: 100),
                        Text(
                          category,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: iconsColors[category],
                          ),
                        ),
                        if (isExpanded)
                          Column(
                            children: mistakeCategories[category]!.map((sub) {
                              bool isSelected = selectedSubCategories.contains(sub);
                              return ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  sub,
                                  style: TextStyle(color: iconsColors[category]),
                                ),
                                leading: Icon(
                                  isSelected ? Icons.check_circle : Icons.check_circle_outline,
                                  color: iconsColors[category],
                                ),
                                onTap: () => toggleSubCategory(sub),
                              );
                            }).toList(),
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
