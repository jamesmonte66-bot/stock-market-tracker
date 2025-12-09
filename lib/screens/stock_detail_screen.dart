// screens/stock_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/stock.dart';
import '../providers/stock_provider.dart';

class StockDetailScreen extends StatelessWidget {
  final Stock stock;
  const StockDetailScreen({required this.stock, super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StockProvider>(context);
    bool isUp = stock.changePercent >= 0;

    List<FlSpot> spots = [];
    for (int i = 0; i < stock.last7Days.length; i++) {
      spots.add(FlSpot(i.toDouble(), stock.last7Days[i]));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(stock.symbol),
        actions: [
          IconButton(
            icon: Icon(provider.isInWatchlist(stock.symbol) ? Icons.star : Icons.star_border,
                color: provider.isInWatchlist(stock.symbol) ? Colors.yellow : Colors.white),
            onPressed: () => provider.toggleWatchlist(stock.symbol),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(stock.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Text('\$${stock.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                const SizedBox(width: 12),
                Row(
                  children: [
                    Icon(isUp ? Icons.arrow_upward : Icons.arrow_downward,
                        color: isUp ? Colors.green : Colors.red, size: 20),
                    const SizedBox(width: 4),
                    Text('${isUp ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%',
                        style: TextStyle(color: isUp ? Colors.green : Colors.red, fontSize: 18)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              height: 250,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 4))]),
              child: LineChart(
                LineChartData(
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: isUp ? Colors.green : Colors.red,
                      dotData: FlDotData(show: true),
                      belowBarData: BarAreaData(show: true, color: (isUp ? Colors.green : Colors.red).withOpacity(0.2)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStat('Open', stock.open),
                    _buildStat('High', stock.high),
                    _buildStat('Low', stock.low),
                    _buildStat('Prev Close', stock.previousClose),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Buy simulated'))),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: const Text('Buy', style: TextStyle(fontSize: 18)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sell simulated'))),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red, padding: const EdgeInsets.symmetric(vertical: 16)),
                    child: const Text('Sell', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, double value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text('\$${value.toStringAsFixed(2)}'),
      ],
    );
  }
}
