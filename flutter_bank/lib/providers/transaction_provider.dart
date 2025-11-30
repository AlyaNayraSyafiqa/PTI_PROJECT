import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/transaction_model.dart';
import '../models/trash_item_model.dart';

class TransactionProvider with ChangeNotifier {
  List<TransactionModel> _transactions = [];
  bool _isLoading = false;

  List<TransactionModel> get transactions => _transactions;
  bool get isLoading => _isLoading;

  List<TransactionModel> getUserTransactions(String userId) {
    return _transactions
        .where((t) => t.sellerId == userId || t.buyerId == userId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<TransactionModel> createSellTransaction({
    required String sellerId,
    required String sellerName,
    required List<TrashItemModel> items,
  }) async {
    final totalAmount = items.fold(0.0, (sum, item) => sum + item.totalPrice);
    final transactionId = DateTime.now().millisecondsSinceEpoch.toString();

    final transaction = TransactionModel(
      id: transactionId,
      sellerId: sellerId,
      sellerName: sellerName,
      items: items,
      totalAmount: totalAmount,
      type: TransactionType.sell,
      status: TransactionStatus.pending,
      createdAt: DateTime.now(),
      qrCode: transactionId, // QR code berisi transaction ID
    );

    _transactions.add(transaction);
    await _saveTransactionsToPrefs();
    notifyListeners();

    return transaction;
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
