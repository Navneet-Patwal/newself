import 'package:appwrite/models.dart';
import 'package:flutter/material.dart';
import 'package:khud/appwrite/auth_api.dart';
import 'package:khud/components/alert_component.dart';
import 'package:khud/constants/constants.dart';

// class CategoryScreen extends StatefulWidget {
//   const CategoryScreen({super.key});
//   @override
//   State<CategoryScreen> createState() => _CategoryScreenState();
// }
//
// class _CategoryScreenState extends State<CategoryScreen> {
//   final Map<String, List<String>> mistakeCategories = {
//     "Cognitive Mistakes": [
//       "Misunderstanding",
//       "Assumption Error",
//       "Lack of Attention to Detail",
//       "Overconfidence"
//     ],
//     "Procedural Mistakes": [
//       "Skipping Steps",
//       "Miscommunication",
//       "Technical Mistake",
//       "Time Mismanagement"
//     ],
//     "Emotional Mistakes": [
//       "Impulsivity",
//       "Fear of Failure",
//       "Overreaction",
//       "Ignoring Feedback"
//     ],
//     "Social & Interpersonal Mistakes": [
//       "Lack of Empathy",
//       "Speaking Without Thinking",
//       "Trusting the Wrong Person",
//       "Poor Conflict Resolution"
//     ],
//     "Ethical & Moral Mistakes": [
//       "Dishonesty",
//       "Breaking Commitments",
//       "Unethical Decision-Making"
//     ],
//     "Learning & Growth Mistakes": [
//       "Not Asking for Help",
//       "Resisting Change",
//       "Not Reviewing Past Mistakes"
//     ],
//   };
//
//   final Map<String, Color> iconsColors = {
//     "Cognitive Mistakes": Color(0xFF3F51B5),
//     "Procedural Mistakes": Color(0xFF003366),
//     "Emotional Mistakes": Color(0xFFFF4F58),
//     "Social & Interpersonal Mistakes": Color(0xFF672A4E),
//     "Ethical & Moral Mistakes": Color(0xFF0B6E4F),
//     "Learning & Growth Mistakes": Color(0xFF235789),
//   };
//
//   final Map<String, Map<String, IconData>> categoryIcons = {
//     "Cognitive Mistakes": {
//       "normal": Icons.lightbulb,
//       "outlined": Icons.lightbulb_outline,
//     },
//     "Procedural Mistakes": {
//       "normal": Icons.settings,
//       "outlined": Icons.settings_outlined,
//     },
//     "Emotional Mistakes": {
//       "normal": Icons.favorite,
//       "outlined": Icons.favorite_border, // Outlined version for favorite
//     },
//     "Social & Interpersonal Mistakes": {
//       "normal": Icons.group,
//       "outlined": Icons.group_outlined,
//     },
//     "Ethical & Moral Mistakes": {
//       "normal": Icons.balance,
//       "outlined": Icons.balance_outlined,
//     },
//     "Learning & Growth Mistakes": {
//       "normal": Icons.school,
//       "outlined": Icons.school_outlined,
//     },
//   };
//
//
//   Map<String, bool> expandedState = {};
//   Set<String> selectedSubCategories = {}; // Track selected subcategories
//
//   @override
//   void initState() {
//     super.initState();
//     for (var category in mistakeCategories.keys) {
//       expandedState[category] = false;
//     }
//   }
//
//   void toggleExpansion(String category) {
//     setState(() {
//       expandedState[category] = !expandedState[category]!;
//     });
//   }
//
//   void toggleSubCategory(String subCategory) {
//     setState(() {
//       if (selectedSubCategories.contains(subCategory)) {
//         selectedSubCategories.remove(subCategory);
//       } else {
//         selectedSubCategories.add(subCategory);
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: Color(0xFFF7E739),
//         resizeToAvoidBottomInset: false,
//         appBar: AppBar(
//           scrolledUnderElevation: 0,
//           elevation: 0,
//           backgroundColor: Color(0xFFF7E739),
//           automaticallyImplyLeading: false,
//           centerTitle: true,
//           title: Text(
//             "Categories",
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30, color: purpleColor),
//           ),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: SingleChildScrollView(
//             child: StaggeredGrid.count(
//               crossAxisCount: 2,
//               mainAxisSpacing: 8,
//               crossAxisSpacing: 8,
//               children: mistakeCategories.keys.map((category) {
//                 bool isExpanded = expandedState[category] ?? false;
//                 return GestureDetector(
//                   onTap: () => toggleExpansion(category),
//                   child: AnimatedContainer(
//                     duration: Duration(milliseconds: 300),
//                     padding: EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(16),
//                       color: Color(0xFFEDDDD4).withAlpha(125),
//                     ),
//                     child: Column(
//                       children: [
//                         Icon(isExpanded?categoryIcons[category]!["normal"]:categoryIcons[category]!["outlined"], color: iconsColors[category], size: 100),
//                         Text(
//                           category,
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: iconsColors[category],
//                           ),
//                         ),
//                         if (isExpanded)
//                           Column(
//                             children: mistakeCategories[category]!.map((sub) {
//                               bool isSelected = selectedSubCategories.contains(sub);
//                               return ListTile(
//                                 contentPadding: EdgeInsets.zero,
//                                 title: Text(
//                                   sub,
//                                   style: TextStyle(color: iconsColors[category], fontWeight: FontWeight.bold),
//                                 ),
//                                 leading: Icon(
//                                   isSelected ? Icons.check_circle : Icons.check_circle_outline,
//                                   color: iconsColors[category],
//                                 ),
//                                 onTap: () => toggleSubCategory(sub),
//                               );
//                             }).toList(),
//                           ),
//                       ],
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

//Tab Ui

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen>
    with TickerProviderStateMixin {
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
    "Social & Interpersonal Mistakes": Color(0xFF672A4E),
    "Ethical & Moral Mistakes": Color(0xFF0B6E4F),
    "Learning & Growth Mistakes": Color(0xFF235789),
  };

  final Map<String, IconData> categoryIcons = {
    "Cognitive Mistakes": Icons.lightbulb,
    "Procedural Mistakes": Icons.settings,
    "Emotional Mistakes": Icons.favorite,
    "Social & Interpersonal Mistakes": Icons.group,
    "Ethical & Moral Mistakes": Icons.balance,
    "Learning & Growth Mistakes": Icons.school,
  };

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: mistakeCategories.length,
      child: Scaffold(
        backgroundColor: Color(0xFFF7E739),
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Categories',
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 30, color: purpleColor),
          ),
          backgroundColor: Color(0xFFF7E739),
          bottom: TabBar(
            splashFactory: NoSplash.splashFactory,
            dividerHeight: 0,
            indicatorAnimation: TabIndicatorAnimation.elastic,
            tabAlignment: TabAlignment.start,
            physics: BouncingScrollPhysics(),
            isScrollable: true,
            tabs: mistakeCategories.keys.map((category) {
              return Tab(
                icon:
                    Icon(categoryIcons[category], color: iconsColors[category]),
                child: Text(
                  category,
                  style: TextStyle(
                      color: iconsColors[category],
                      fontWeight: FontWeight.bold),
                ),
              );
            }).toList(),
          ),
        ),
        body: TabBarView(
          children: mistakeCategories.keys.map((category) {
            return DefaultTabController(
              length: mistakeCategories[category]!.length,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: TabBar(
                      tabAlignment: TabAlignment.start,
                      isScrollable: true,
                      physics: BouncingScrollPhysics(),
                      splashFactory: NoSplash.splashFactory,
                      indicator: BoxDecoration(
                        color: iconsColors[category],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      dividerHeight: 0,
                      labelColor: Colors.white,
                      unselectedLabelColor: iconsColors[category],
                      tabs: mistakeCategories[category]!.map((subCategory) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Tab(text: subCategory),
                        );
                      }).toList(),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: mistakeCategories[category]!.map((subCategory) {
                        return FutureBuilder(
                            future: subCategoryMistakes(subCategory),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return Center(
                                    child: CircularProgressIndicator()); // Loading state
                              } else if (snapshot.hasError) {
                                return Center(
                                    child: Text("Error fetching alerts"));
                              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                                return Center(
                                    child: Text( "No $subCategory data found",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,color: purpleColor),
                                ));
                              } else {
                                return ListView.builder(
                                    itemCount: snapshot.data!.length,
                                    itemBuilder: (context, index) {
                                      Document mistake = snapshot.data![index];
                                      return AlertComponent(id: mistake.$id,
                                          title: mistake.data["title"],
                                          description: mistake.data['description'],
                                          alertDate: DateTime.parse(mistake.data["alertDate"]).toLocal(),
                                          createdAt: DateTime.parse(mistake.$createdAt).toLocal(),
                                          show: false,
                                      );

                                    });
                              }
                            });
                      }).toList(),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
