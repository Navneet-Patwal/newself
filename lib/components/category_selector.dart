import 'package:flutter/material.dart';
import 'package:khud/constants/constants.dart'; // Import constants file

class CategorySelector extends StatefulWidget {
  final Function(String, String) onSelectionChanged;

  const CategorySelector({super.key, required this.onSelectionChanged});

  @override
  CategorySelectorState createState() => CategorySelectorState();
}

class CategorySelectorState extends State<CategorySelector> {
  String? selectedCategory;
  String? selectedSubCategory;
  bool showSubcategory = false;


  @override
  Widget build(BuildContext context) {
    return Wrap(// Prevents unnecessary scrolling
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: purpleColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Select Category:", style: TextStyle(fontSize: 14, color:whiteColor)),
              DropdownButton<String>(
                value: selectedCategory,
                hint: Text("Choose a Category", style: TextStyle(color: whiteColor)),
                isExpanded: true,
                dropdownColor: learning,
                underline: SizedBox(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedCategory = newValue;
                    selectedSubCategory = null;
                    showSubcategory = true;
                  });
                  // Pass selected category and subcategory to parent
                  if (selectedCategory != null && selectedSubCategory != null) {
                    widget.onSelectionChanged(selectedCategory!, selectedSubCategory!);
                  }
                },
                items: categories.keys.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category, style: TextStyle(fontSize: 14, color: whiteColor)),
                  );
                }).toList(),
              ),
            ],
          ),
        ),


        // Subcategory Dropdown (Animated)
        Container(
          margin: const EdgeInsets.only(top: 10),

          decoration: BoxDecoration(
            color: purpleColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: showSubcategory
              ? Container(
            decoration: BoxDecoration(
                border: Border.all(color: purpleColor),
                color: purpleColor,
                borderRadius:
                BorderRadius.all(Radius.circular(12))),
            padding: const EdgeInsets.all(8),
                child: Wrap(
                            children: [
                Text("Select Subcategory:", style: TextStyle(fontSize: 14, color:whiteColor)),
                DropdownButton<String>(
                  value: selectedSubCategory,
                  hint: Text("Choose a Subcategory", style: TextStyle(color: whiteColor, fontSize: 14)),
                  isExpanded: true,
                  dropdownColor: learning,
                  underline: SizedBox(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedSubCategory = newValue;
                      widget.onSelectionChanged(selectedCategory!, selectedSubCategory!);
                    });
                  },
                  items: categories[selectedCategory]!.map((String subCategory) {
                    return DropdownMenuItem<String>(
                      value: subCategory,
                      child: Text(subCategory, style: TextStyle(fontSize: 14, color: whiteColor)),
                    );
                  }).toList(),
                ),
                            ],
                          ),
              )
              : SizedBox(),
        ),
      ],
    );
  }
}
