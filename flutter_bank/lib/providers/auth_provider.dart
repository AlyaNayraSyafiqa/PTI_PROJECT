import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  Future<void> login(String email, String password, UserType userType) async {
    _isLoading = true;
    notifyListeners();

    // Simulasi login (dalam produksi, gunakan API backend)
    await Future.delayed(const Duration(seconds: 1));

    _currentUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: email.split('@')[0],
      email: email,
      userType: userType,
      balance: 0.0,
      isWalletActivated: false,
    );

    await _saveUserToPrefs();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> register(
      String name, String email, String password, UserType userType) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _currentUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      userType: userType,
      balance: 0.0,
      isWalletActivated: false,
    );

    await _saveUserToPrefs();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    notifyListeners();
  }

  Future<void> activateWallet() async {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        isWalletActivated: true,
        balance: 20000.0, // Aktivasi dengan deposit 20k
      );
      await _saveUserToPrefs();
      notifyListeners();
    }
  }

  Future<void> updateBalance(double amount) async {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        balance: _currentUser!.balance + amount,
      );
      await _saveUserToPrefs();
      notifyListeners();
    }
  }

  Future<void> updateUserStats(double weight, int points) async {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        totalTrashWeight: _currentUser!.totalTrashWeight + weight,
        totalPoints: _currentUser!.totalPoints + points,
      );
      await _saveUserToPrefs();
      notifyListeners();
    }
  }

  Future<void> _saveUserToPrefs() async {
    if (_currentUser != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user', jsonEncode(_currentUser!.toJson()));
    }
  }

  Future<void> loadUserFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user');
    if (userJson != null) {
      _currentUser = UserModel.fromJson(jsonDecode(userJson));
      notifyListeners();
    }
  }
}
