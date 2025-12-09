import 'dart:math';
import '../models/stock.dart';

class MockApiService {
  final Random _rand = Random();

  Future<List<Stock>> fetchStocks() async {
    await Future.delayed(const Duration(seconds: 1));
    List<Stock> stocks = [
      Stock(symbol: 'AAPL', name: 'Apple Inc.', price: 172.5, changePercent: 1.25, last7Days: _generateRandomTrend(170, 175), open: 171, high: 173, low: 170, previousClose: 171.5),
      Stock(symbol: 'GOOGL', name: 'Alphabet Inc.', price: 135.3, changePercent: -0.85, last7Days: _generateRandomTrend(134, 136), open: 135, high: 136, low: 134, previousClose: 136),
      Stock(symbol: 'AMZN', name: 'Amazon.com Inc.', price: 108.4, changePercent: 0.6, last7Days: _generateRandomTrend(107, 109), open: 108, high: 109, low: 107, previousClose: 108),
      Stock(symbol: 'MSFT', name: 'Microsoft Corp.', price: 312.2, changePercent: 0.9, last7Days: _generateRandomTrend(310, 315), open: 311, high: 313, low: 310, previousClose: 311),
      Stock(symbol: 'TSLA', name: 'Tesla Inc.', price: 210.5, changePercent: -2.1, last7Days: _generateRandomTrend(208, 215), open: 212, high: 215, low: 208, previousClose: 214),
    ];
    return stocks;
  }

  List<double> _generateRandomTrend(double min, double max) {
    return List.generate(7, (_) => min + _rand.nextDouble() * (max - min));
  }
}
