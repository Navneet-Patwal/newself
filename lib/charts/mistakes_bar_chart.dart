import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:khud/constants/constants.dart';

class MistakesBarChart extends StatefulWidget {
  final Map<String, int> mistakeStats;

  const MistakesBarChart({super.key, required this.mistakeStats});

  @override
  State<MistakesBarChart> createState() => _MistakesBarChartState();
}

class _MistakesBarChartState extends State<MistakesBarChart> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    List<String> categories = widget.mistakeStats.keys.toList();
    List<int> values = widget.mistakeStats.values.toList();
    int maxMistakes = values.reduce((a, b) => a > b ? a : b);

    List<BarChartGroupData> barGroups = [];
    for (int i = 0; i < categories.length; i++) {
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
          padding: EdgeInsets.all(15), // Closer title
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_graph),
              Text(
                " Mistake Analysis",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                      padding: EdgeInsets.symmetric( horizontal: 4.0), // Moves label closer to bars
                      child:  Text(
                        "Number of Mistakes",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ),
                   // Reduce size to bring closer
                    sideTitles: SideTitles(showTitles: false), // Hide Y-axis numbers
                  ), // Hide Y-axis numbers
                  rightTitles: AxisTitles(
                      sideTitles: SideTitles(
                          showTitles: false)), // Hide right Y-axis
                  topTitles: AxisTitles(
                      sideTitles:
                          SideTitles(showTitles: false)), // Hide top labels
                  bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                          showTitles: false)), // Hide bottom labels
                ),
                gridData: FlGridData(show: true), // No grid lines
                borderData: FlBorderData(
                    show: true,
                  border: Border(
                    //left: BorderSide(color: purpleColor, width: 0.4),
                    bottom: BorderSide(color: purpleColor,width: 0.4)
                  )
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
                      getTooltipColor: (group) => purpleColor),
                  touchCallback: (event, response) {
                    if (response != null && response.spot != null) {
                      setState(() {
                        selectedIndex = response.spot!.touchedBarGroupIndex;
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
                          Icon(Icons.check_circle, color: Colors.deepOrangeAccent,),
                          Text(
                            " ${categories[selectedIndex!]}",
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

      ],
    );
  }
}
