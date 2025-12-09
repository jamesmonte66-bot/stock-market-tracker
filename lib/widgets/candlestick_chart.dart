// widgets/candlestick_chart.dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CandlestickChart extends StatelessWidget {
  final List<double> data; // simplified as closing prices for demo
  const CandlestickChart({required this.data, super.key});

  @override
  Widget build(BuildContext context) {
    List<FlSpot> spots = [];
    for (int i = 0; i < data.length; i++) {
      spots.add(FlSpot(i.toDouble(), data[i]));
    }

    return SizedBox(
      height: 250,
      child: LineChart(
        LineChartData(
          borderData: FlBorderData(show: false),
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(show: true),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: Colors.green,
              belowBarData: BarAreaData(show: true, color: Colors.green.withOpacity(0.3)),
            ),
          ],
        ),
      ),
    );
  }
}
