import 'package:flutter/material.dart';
import '../models/stock.dart';
import 'package:fl_chart/fl_chart.dart';

class RobinhoodStockTile extends StatelessWidget {
  final Stock stock;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const RobinhoodStockTile({
    required this.stock,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteToggle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    bool isUp = stock.changePercent >= 0;

    List<FlSpot> spots = [];
    for (int i = 0; i < stock.last7Days.length; i++) {
      spots.add(FlSpot(i.toDouble(), stock.last7Days[i]));
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isUp
                ? [Colors.green.shade400, Colors.green.shade200]
                : [Colors.red.shade400, Colors.red.shade200],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: isUp ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(stock.symbol,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 4),
                  Text(stock.name, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('\$${stock.price.toStringAsFixed(2)}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(isUp ? Icons.arrow_upward : Icons.arrow_downward, size: 16, color: Colors.white),
                      const SizedBox(width: 4),
                      Text('${stock.changePercent.toStringAsFixed(2)}%',
                          style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: SizedBox(
                height: 50,
                child: LineChart(
                  LineChartData(
                    borderData: FlBorderData(show: false),
                    titlesData: FlTitlesData(show: false),
                    gridData: FlGridData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        color: Colors.white,
                        dotData: FlDotData(show: false),
                        belowBarData: BarAreaData(show: true, color: Colors.white.withOpacity(0.2)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IconButton(
              icon: Icon(isFavorite ? Icons.star : Icons.star_border, color: Colors.white),
              onPressed: onFavoriteToggle,
            ),
          ],
        ),
      ),
    );
  }
}
