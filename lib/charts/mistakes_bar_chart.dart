import 'package:appwrite/models.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:khud/constants/constants.dart';

import '../appwrite/auth_api.dart';

class MistakesBarChart extends StatefulWidget {
  final Map<String, int> mistakeStats; // Category -> Mistake Count
  final Map<String, Map<String, int>>
      subCategoryMistakeStats; // Category -> Subcategory -> Mistake Count

  const MistakesBarChart({
    super.key,
    required this.mistakeStats,
    required this.subCategoryMistakeStats,
  });

  @override
  State<MistakesBarChart> createState() => _MistakesBarChartState();
}

class _MistakesBarChartState extends State<MistakesBarChart>
    with SingleTickerProviderStateMixin {
  int? selectedIndex;
  String? selectedCategory;
  late AnimationController _controller;
  int? selectedSubCategory; // Stores the index of the selected pie section
  String?
      selectedSubCategoryName; // Stores the name of the selected subcategory

  final Map<String, Color> _colorMap = {}; // Store assigned colors

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _getColor(String subCategory) {
    if (!_colorMap.containsKey(subCategory)) {
      _colorMap[subCategory] = _generateUniqueColor(_colorMap.length);
    }
    return _colorMap[subCategory]!;
  }

// Pick colors optimized for yellow background
  Color _generateUniqueColor(int index) {
    return colorsPieChart[
        index % colorsPieChart.length]; // Rotate through colors
  }


  @override
  Widget build(BuildContext context) {
    List<String> categoryNames = widget.mistakeStats.keys.toList();
    List<int> values = widget.mistakeStats.values.toList();

    List<BarChartGroupData> barGroups = [];
    for (int i = 0; i < categoryNames.length; i++) {
      bool isSelected = selectedIndex == i;
      barGroups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: values[i].toDouble(),
              width: isSelected ? 32 : 26, // Slightly widen selected bar
              borderRadius: BorderRadius.circular(10),
              color: isSelected ? Colors.orangeAccent : Colors.blueAccent,
              gradient: LinearGradient(
                colors: isSelected
                    ? [Colors.orange, Colors.deepOrange]
                    : [Colors.blueAccent, Colors.lightBlue],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Title with Animation
        TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 800),
          tween: Tween(begin: 0, end: 1),
          builder: (context, value, child) => Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, (1 - value) * -20),
              child: child,
            ),
          ),
          child: const Padding(
            padding: EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.auto_graph, size: 30, color: purpleColor),
                SizedBox(width: 5),
                Text(
                  " Mistakes Analysis",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: purpleColor,
                  ),
                ),
              ],
            ),
          ),
        ),

        // Animated Bar Chart
        SizedBox(
          height: 300,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            child: BarChart(
              BarChartData(
                titlesData: const FlTitlesData(
                  leftTitles: AxisTitles(
                    axisNameWidget: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.0),
                      child: Text(
                        "Number of Mistakes",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles:
                      AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles:
                      AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles:
                      AxisTitles(
                        axisNameWidget: Padding(
                          padding: EdgeInsets.only(top:0),
                          child: Text(
                            "Categories",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        axisNameSize: 40
                      ),
                ),
                gridData: const FlGridData(show: true),
                borderData: FlBorderData(
                  show: true,
                  border: const Border(
                    bottom: BorderSide(color: Colors.purple, width: 0.4),
                  ),
                ),
                barGroups: barGroups,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        "${rod.toY.toInt()}",
                        const TextStyle(color: Colors.white),
                      );
                    },
                  ),
                  touchCallback: (event, response) {
                    if (response != null && response.spot != null) {
                      setState(() {
                        selectedIndex = response.spot!.touchedBarGroupIndex;
                        selectedCategory = categoryNames[selectedIndex!];
                        _controller.forward(from: 0); // Animate pie chart
                      });
                    }
                  },
                  enabled: true,
                ),
              ),
            ),
          ),
        ),

        // Selected Category Text with Animation
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: child,
          ),
          child: selectedIndex != null
              ? Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.check_circle,
                          color: Colors.deepOrangeAccent),
                      Text(
                        " ${categoryNames[selectedIndex!]}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                        key: ValueKey(selectedIndex),
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),

        // Animated Pie Chart
        AnimatedOpacity(
          opacity: selectedCategory != null ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: AnimatedScale(
            scale: selectedCategory != null ? 1.0 : 0.8,
            duration: const Duration(milliseconds: 500),
            child: selectedCategory != null
                ? _buildPieChart(selectedCategory!)
                : const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }

  Widget _buildPieChart(String category) {
    if (!widget.subCategoryMistakeStats.containsKey(category)) {
      return const SizedBox.shrink(); // Hide chart if no subcategories exist
    }

    Map<String, int> subCategoryCounts =
        widget.subCategoryMistakeStats[category]!;
    int totalMistakes =
        subCategoryCounts.values.fold(0, (sum, value) => sum + value);

    int? touchedIndex; // Track the touched section
    String? selectedSubCategoryName; // Track selected subcategory

    return StatefulBuilder(
      builder: (context, setState) {
        return Column(
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.pie_chart, color: purpleColor, size: 30),
                Text(
                  " Breakdown of $category",
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: purpleColor),
                ),
              ],
            ),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: subCategoryCounts.entries.map((entry) {
                    int index =
                        subCategoryCounts.keys.toList().indexOf(entry.key);
                    double percentage = (entry.value / totalMistakes) * 100;

                    return PieChartSectionData(
                      value: entry.value.toDouble(),
                      title: "${percentage.toStringAsFixed(1)}%",
                      radius: touchedIndex == index
                          ? 60
                          : 50, // Elevate touched section
                      titleStyle: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            color: Colors.black.withAlpha(255),
                            offset: const Offset(1, 1),
                            blurRadius: 2,
                          )
                        ],
                      ),
                      color: _getColor(entry.key).withAlpha(
                          touchedIndex == index ? 255 : 220), // Change opacity
                    );
                  }).toList(),
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                  pieTouchData: PieTouchData(
                    touchCallback:
                        (FlTouchEvent event, PieTouchResponse? response) {
                      if (event is FlTapUpEvent) {
                        // Ensure it's a tap, not a scroll
                        if (response != null &&
                            response.touchedSection != null) {
                          setState(() {
                            touchedIndex =
                                response.touchedSection!.touchedSectionIndex;
                            selectedSubCategoryName =
                                subCategoryCounts.keys.toList()[touchedIndex!];
                          });
                        }
                      }
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Legend for subcategories
            Column(
              children: subCategoryCounts.entries.map((entry) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: _getColor(entry.key),
                        borderRadius: BorderRadius.circular(2),
                        border: Border.all(
                          color: touchedIndex ==
                                  subCategoryCounts.keys
                                      .toList()
                                      .indexOf(entry.key)
                              ? Colors.black
                              : Colors.transparent, // Add border to selected
                          width: 1.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      entry.key,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: purpleColor),
                    ),
                  ],
                );
              }).toList(),
            ),

            // ✅ Show mistake details when a subcategory is selected
            if (selectedSubCategoryName != null)
              _showMistakeDetails(category, selectedSubCategoryName!),
          ],
        );
      },
    );
  }

  Widget _showMistakeDetails(String category, String subCategory) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Card(
        color: Colors.blueGrey[50], // Subtle background for contrast
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 4, // Light shadow for depth
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Title Row with Lightbulb Icon
              Row(
                children: [
                  const Icon(Icons.lightbulb, color: Colors.teal, size: 24),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Lessons from $subCategory",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                      maxLines: 2, // Allows wrapping
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 🔄 FutureBuilder to Fetch Mistakes
              FutureBuilder<List<Document>>(
                future: getMistakesList(category, subCategory),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: CircularProgressIndicator(color: Colors.teal),
                      ),
                    );
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Text(
                        "No mistakes found. Keep up the good work! 🎉",
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    );
                  }

                  Set<int> expandedIndexes = {}; // Track expanded items

                  return StatefulBuilder(
                    builder: (context, setState) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.lightBlue[100], // Soft blue tone
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.teal, width: 1.2),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: snapshot.data!.length,
                            itemBuilder: (context, index) {
                              Document mistake = snapshot.data![index];
                              bool isExpanded = expandedIndexes.contains(index);

                              return Column(
                                children: [
                                  ListTile(
                                    leading: const Icon(Icons.check_circle,
                                        color: Colors.green),
                                    title: Text(
                                      mistake.data["title"],
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    trailing: Icon(
                                      isExpanded
                                          ? Icons.keyboard_arrow_down
                                          : Icons.keyboard_arrow_right,
                                      color: Colors.grey[600],
                                    ),
                                    onTap: () {
                                      setState(() {
                                        if (isExpanded) {
                                          expandedIndexes.remove(index);
                                        } else {
                                          expandedIndexes.add(index);
                                        }
                                      });
                                    },
                                  ),
                                  // Description Container (Expands when tapped)
                                  AnimatedSize(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                    child: isExpanded
                                        ? Padding(
                                      padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 8.0),
                                      child: Align(
                                        alignment: Alignment.centerLeft, // Ensures left alignment
                                        child: Text(
                                          mistake.data["description"],
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ),
                                    )
                                        : const SizedBox.shrink(),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }


}
