// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/stock_provider.dart';
import '../widgets/robinhood_stock_tile.dart';
import 'stock_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock Tracker'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(104),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search stocks...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),
              ),
              TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'All Stocks'),
                  Tab(text: 'Watchlist'),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Consumer<StockProvider>(
        builder: (context, provider, child) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Filter all stocks based on search query
          final filteredStocks = provider.stocks.where((stock) {
            final query = searchQuery.toLowerCase();
            return stock.name.toLowerCase().contains(query) ||
                stock.symbol.toLowerCase().contains(query);
          }).toList();

          // Filter watchlist stocks
          final watchlistStocks = provider.stocks
              .where((stock) => provider.isInWatchlist(stock.symbol))
              .toList();

          return TabBarView(
            controller: _tabController,
            children: [
              RefreshIndicator(
                onRefresh: provider.fetchStocks,
                child: filteredStocks.isEmpty
                    ? const Center(child: Text('No stocks found.'))
                    : ListView.builder(
                        padding: const EdgeInsets.only(top: 8, bottom: 16),
                        itemCount: filteredStocks.length,
                        itemBuilder: (context, index) {
                          final stock = filteredStocks[index];
                          return RobinhoodStockTile(
                            stock: stock,
                            isFavorite: provider.isInWatchlist(stock.symbol),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => StockDetailScreen(stock: stock),
                              ),
                            ),
                            onFavoriteToggle: () =>
                                provider.toggleWatchlist(stock.symbol),
                          );
                        },
                      ),
              ),
              RefreshIndicator(
                onRefresh: provider.fetchStocks,
                child: watchlistStocks.isEmpty
                    ? const Center(child: Text('No stocks in watchlist.'))
                    : ListView.builder(
                        padding: const EdgeInsets.only(top: 8, bottom: 16),
                        itemCount: watchlistStocks.length,
                        itemBuilder: (context, index) {
                          final stock = watchlistStocks[index];
                          return RobinhoodStockTile(
                            stock: stock,
                            isFavorite: true,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => StockDetailScreen(stock: stock),
                              ),
                            ),
                            onFavoriteToggle: () =>
                                provider.toggleWatchlist(stock.symbol),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
