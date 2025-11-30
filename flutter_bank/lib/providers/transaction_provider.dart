import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/transaction_model.dart';
import '../models/trash_item_model.dart';
import '../services/api_service.dart';
import '../config/api_config.dart';

class TransactionProvider with ChangeNotifier {
  List<TransactionModel> _transactions = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<TransactionModel> get transactions => _transactions;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<TransactionModel> getUserTransactions(String userId) {
    return _transactions
        .where((t) => t.sellerId == userId || t.buyerId == userId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> fetchTransactions(String userId, String token) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiService.get(
        endpoint: ApiConfig.getTransactions(userId),
        token: token,
      );

      final List<dynamic> data = response['transactions'] ?? [];
      _transactions = data.map((json) => TransactionModel.fromJson(json)).toList();

      await _saveTransactionsToPrefs();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<TransactionModel?> createSellTransaction({
    required String sellerId,
    required String sellerName,
    required List<TrashItemModel> items,
    required String token,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final totalAmount = items.fold(0.0, (sum, item) => sum + item.totalPrice);
      
      final response = await ApiService.post(
        endpoint: ApiConfig.createTransaction,
        token: token,
        body: {
          'seller_id': sellerId,
          'seller_name': sellerName,
          'items': items.map((item) => item.toJson()).toList(),
          'total_amount': totalAmount,
          'type': 'sell',
          'status': 'pending',
        },
      );

      final transaction = TransactionModel.fromJson(response['transaction']);
      _transactions.add(transaction);
      await _saveTransactionsToPrefs();
      
      _isLoading = false;
      notifyListeners();
      return transaction;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  Future<void> completeTransaction(String transactionId, String buyerId,
      String buyerName, double buyerBalance) async {
    final index = _transactions.indexWhere((t) => t.id == transactionId);
    if (index != -1) {
      final transaction = _transactions[index];

      // Cek apakah buyer punya saldo cukup
      if (buyerBalance < transaction.totalAmount) {
        throw Exception('Saldo tidak cukup');
      }

      _transactions[index] = transaction.copyWith(
        buyerId: buyerId,
        buyerName: buyerName,
        status: TransactionStatus.completed,
      );

      await _saveTransactionsToPrefs();
      notifyListeners();
    }
  }

  Future<void> loadTransactionsFromPrefs() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final transactionsJson = prefs.getString('transactions');

    if (transactionsJson != null) {
      final List<dynamic> decoded = jsonDecode(transactionsJson);
      _transactions =
          decoded.map((json) => TransactionModel.fromJson(json)).toList();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _saveTransactionsToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final transactionsJson =
        jsonEncode(_transactions.map((t) => t.toJson()).toList());
    await prefs.setString('transactions', transactionsJson);
  }

  // Get leaderboard data (Dihapus)
  // Map<String, dynamic> getLeaderboardData() { ... }
}
