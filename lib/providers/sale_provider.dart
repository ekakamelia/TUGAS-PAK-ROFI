import 'package:flutter/foundation.dart';
import '../models/sale.dart';
import '../models/sale_item.dart';
import '../database/database_helper.dart';

class SaleProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  List<Sale> _sales = [];
  double _todayTotal = 0.0;
  int _todayTransactions = 0;

  // Sample sales data for demo
  final List<Sale> _sampleSales = [
    Sale(
      id: 1,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      totalAmount: 45000,
      paymentMethod: 'cash',
      items: [
        SaleItem(
          productId: 1,
          productName: 'Nasi Goreng',
          quantity: 2,
          price: 15000,
        ),
        SaleItem(
          productId: 3,
          productName: 'Es Teh Manis',
          quantity: 3,
          price: 5000,
        ),
      ],
    ),
    Sale(
      id: 2,
      date: DateTime.now().subtract(const Duration(hours: 1)),
      totalAmount: 100000,
      paymentMethod: 'card',
      items: [
        SaleItem(
          productId: 6,
          productName: 'Wireless Mouse',
          quantity: 1,
          price: 75000,
        ),
        SaleItem(
          productId: 5,
          productName: 'USB Cable',
          quantity: 1,
          price: 25000,
        ),
      ],
    ),
  ];

  List<Sale> get sales => _sales;
  double get todayTotal => _todayTotal;
  int get todayTransactions => _todayTransactions;

  Future<void> loadSales() async {
    // For demo purposes, use sample data instead of database
    _sales = _sampleSales;
    await _loadTodayStats();
    notifyListeners();

    // Uncomment below for actual database usage
    // _sales = await _dbHelper.getSales();
    // await _loadTodayStats();
    // notifyListeners();
  }

  Future<void> _loadTodayStats() async {
    // For demo purposes, calculate from sample data
    _todayTotal = _sales.fold(0.0, (sum, sale) => sum + sale.totalAmount);
    _todayTransactions = _sales.length;

    // Uncomment below for actual database usage
    // _todayTotal = await _dbHelper.getTotalSalesToday();
    // _todayTransactions = await _dbHelper.getTotalTransactionsToday();
  }

  Future<Sale?> getSale(int id) async {
    return await _dbHelper.getSale(id);
  }

  Future<bool> addSale(Sale sale) async {
    try {
      int id = await _dbHelper.insertSale(sale);
      sale.id = id;
      _sales.insert(0, sale); // Add to beginning since ordered by date desc
      await _loadTodayStats(); // Refresh stats
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  List<Sale> getSalesByDateRange(DateTime start, DateTime end) {
    return _sales.where((sale) {
      return sale.date.isAfter(start.subtract(const Duration(days: 1))) &&
          sale.date.isBefore(end.add(const Duration(days: 1)));
    }).toList();
  }

  double getTotalSalesByDateRange(DateTime start, DateTime end) {
    return getSalesByDateRange(
      start,
      end,
    ).fold(0.0, (sum, sale) => sum + sale.totalAmount);
  }

  Map<String, double> getSalesByPaymentMethod(DateTime start, DateTime end) {
    Map<String, double> result = {};
    var salesInRange = getSalesByDateRange(start, end);

    for (var sale in salesInRange) {
      result[sale.paymentMethod] =
          (result[sale.paymentMethod] ?? 0) + sale.totalAmount;
    }

    return result;
  }

  Future<void> refreshStats() async {
    await _loadTodayStats();
    notifyListeners();
  }
}
