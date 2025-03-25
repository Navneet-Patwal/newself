import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:khud/constants/constants.dart';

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

class _MistakesBarChartState extends State<MistakesBarChart> {
  int? selectedIndex;
  String? selectedCategory;



  final Map<String, Color> _colorMap = {}; // Store assigned colors

  Color _getColor(String subCategory) {
    if (!_colorMap.containsKey(subCategory)) {
      _colorMap[subCategory] = _generateUniqueColor(_colorMap.length);
    }
    return _colorMap[subCategory]!;
  }

// Pick colors optimized for yellow background
  Color _generateUniqueColor(int index) {
    List<Color> colors = [
      Colors.redAccent, // Stands out well
      Colors.deepPurple, // Strong contrast
      Colors.teal, // Good balance with yellow
      Colors.blueAccent, // Stands out and is readable
      Colors.deepOrange, // Strong contrast
      Colors.green, // A nice natural contrast
      Colors.brown,
    ];
    return colors[index % colors.length]; // Rotate through colors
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
              width: 26,
              borderRadius: BorderRadius.circular(10),
              color: isSelected ? Colors.orangeAccent : Colors.blueAccent,
              gradient: isSelected
                  ? const LinearGradient(
                colors: [Colors.orange, Colors.deepOrange],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )
                  : const LinearGradient(
                colors: [Colors.blueAccent, Colors.lightBlue],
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
        const Padding(
          padding: EdgeInsets.all(15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_graph, size: 30, color: purpleColor,),
              Text(
                " Mistake Analysis",
                style: TextStyle(fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: purpleColor),
              ),
            ],
          ),
        ),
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
                            fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ),
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles:
                  AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles:
                  AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles:
                  AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                gridData: const FlGridData(show: true),
                borderData: FlBorderData(
                  show: true,
                  border: const Border(
                    bottom: BorderSide(color: purpleColor, width: 0.4),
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
                      });
                    }
                  },
                  enabled: true,
                ),
              ),
            ),
          ),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: selectedIndex != null
              ? Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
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
                          color: Colors.blue),
                      key: ValueKey(selectedIndex),
                    ),
                  ],
                ),
              ),
            ],
          )
              : const SizedBox.shrink(),
        ),

        // Show Pie Chart when a category is selected
        if (selectedCategory != null) _buildPieChart(selectedCategory!),
      ],
    );
  }

  // Widget _buildPieChart(String category) {
  //   if (!widget.subCategoryMistakeStats.containsKey(category)) {
  //     return const SizedBox.shrink(); // If no subcategories exist, hide chart
  //   }
  //
  //   Map<String, int> subCategoryCounts =
  //       widget.subCategoryMistakeStats[category]!;
  //
  //   List<PieChartSectionData> pieSections =
  //       subCategoryCounts.entries.map((entry) {
  //     return PieChartSectionData(
  //       value: entry.value.toDouble(),
  //       title: "${entry.key}\n(${entry.value})",
  //       radius: 50,
  //       titleStyle: const TextStyle(
  //           fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
  //       color: _getColor(entry.key),
  //     );
  //   }).toList();
  //
  //   return Column(
  //     children: [
  //       const SizedBox(height: 20),
  //       Text(
  //         "📌 Breakdown of $category",
  //         style: const TextStyle(
  //             fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
  //       ),
  //       SizedBox(
  //         height: 200,
  //         child: PieChart(
  //           PieChartData(
  //             sections: pieSections,
  //             centerSpaceRadius: 40,
  //             sectionsSpace: 2,
  //             pieTouchData: PieTouchData(enabled: true),
  //             // Reduce gaps to fit text better
  //           ),
  //         ),
  //       ),
  //       Column(
  //         children: subCategoryCounts.entries.map((entry) {
  //           return Row(
  //             mainAxisAlignment: MainAxisAlignment.center,
  //             children: [
  //               Container(
  //                   width: 10,
  //                   height: 10,
  //                   color: _getColor(entry.key)), // Color Indicator
  //               SizedBox(width: 5),
  //               Text(entry.key,
  //                   style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold))
  //             ],
  //           );
  //         }).toList(),
  //       )
  //     ],
  //   );
  // }


  Widget _buildPieChart(String category) {
    if (!widget.subCategoryMistakeStats.containsKey(category)) {
      return const SizedBox.shrink(); // If no subcategories exist, hide chart
    }

    Map<String, int> subCategoryCounts = widget
        .subCategoryMistakeStats[category]!;

    int totalMistakes = subCategoryCounts.values.fold(
        0, (sum, value) => sum + value);

    List<PieChartSectionData> pieSections = subCategoryCounts.entries.map((
        entry) {
      double percentage = (entry.value / totalMistakes) * 100;

      return PieChartSectionData(
        value: entry.value.toDouble(),
        title: "${percentage.toStringAsFixed(1)}%",
        // Show percentage
        radius: 50,
        titleStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          shadows: [
            Shadow(
              color: Colors.black.withAlpha(255),
              offset: Offset(1, 1),
              blurRadius: 2,
            )
          ],
        ),
        color: _getColor(entry.key),
      );
    }).toList();

    return Column(
      children: [
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.grain_sharp, color: purpleColor, size: 30,),
            Text(
              " Breakdown of $category",
              style: const TextStyle(fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: purpleColor),
            ),
          ],
        ),
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sections: pieSections,
              centerSpaceRadius: 40,
              sectionsSpace: 2,
              pieTouchData: PieTouchData(enabled: true),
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
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  entry.key,
                  style: const TextStyle(fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: purpleColor),
                )
              ],
            );
          }).toList(),
        )
      ],
    );
  }


}