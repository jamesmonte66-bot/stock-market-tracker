import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/stock.dart';
import '../services/mock_api_service.dart';

class StockProvider extends ChangeNotifier {
  final MockApiService apiService = MockApiService();

  List<Stock> _stocks = [];
  List<Stock> get stocks => _stocks;

  List<Stock> _filteredStocks = [];
  List<Stock> get filteredStocks => _filteredStocks;

  List<String> _watchlist = [];
  List<String> get watchlist => _watchlist;

  bool _loading = true;
  bool get loading => _loading;

  StockProvider() {
    fetchStocks();
    loadWatchlist();
  }

  Future<void> fetchStocks() async {
    _loading = true;
    notifyListeners();
    try {
      _stocks = await apiService.fetchStocks();
      _filteredStocks = _stocks; // Initialize filtered list
    } catch (e) {
      debugPrint('Error fetching stocks: $e');
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> loadWatchlist() async {
    final prefs = await SharedPreferences.getInstance();
    _watchlist = prefs.getStringList('watchlist') ?? [];
    notifyListeners();
  }

  Future<void> toggleWatchlist(String symbol) async {
    final prefs = await SharedPreferences.getInstance();
    if (_watchlist.contains(symbol)) {
      _watchlist.remove(symbol);
    } else {
      _watchlist.add(symbol);
    }
    await prefs.setStringList('watchlist', _watchlist);
    notifyListeners();
  }

  bool isInWatchlist(String symbol) => _watchlist.contains(symbol);

  /// --- New Search Functionality ---
  void searchStocks(String query) {
    if (query.isEmpty) {
      _filteredStocks = _stocks;
    } else {
      _filteredStocks = _stocks.where((stock) {
        final lowerQuery = query.toLowerCase();
        return stock.name.toLowerCase().contains(lowerQuery) ||
               stock.symbol.toLowerCase().contains(lowerQuery);
      }).toList();
    }
    notifyListeners();
  }
}
