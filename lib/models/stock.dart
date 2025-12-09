class Stock {
  final String symbol;
  final String name;
  final double price;
  final double changePercent;
  final List<double> last7Days;
  final double open;
  final double high;
  final double low;
  final double previousClose;

  Stock({
    required this.symbol,
    required this.name,
    required this.price,
    required this.changePercent,
    required this.last7Days,
    required this.open,
    required this.high,
    required this.low,
    required this.previousClose,
  });
}
