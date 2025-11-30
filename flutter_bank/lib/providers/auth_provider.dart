import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../config/api_config.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _token;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null && _token != null;
  String? get errorMessage => _errorMessage;
  String? get token => _token;

  Future<bool> login(String email, String password, UserType userType) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiService.post(
        endpoint: ApiConfig.login,
        body: {
          'email': email,
          'password': password,
        },
      );

      _token = response['token'];
      _currentUser = UserModel.fromJson(response['user']);

      await _saveUserToPrefs();
      await _saveToken();

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(
      String name, String email, String password, UserType userType) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiService.post(
        endpoint: ApiConfig.register,
        body: {
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': password,
          'user_type': userType == UserType.user ? 'user' : 'community',
        },
      );

      _token = response['token'];
      _currentUser = UserModel.fromJson(response['user']);

      await _saveUserToPrefs();
      await _saveToken();

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    await prefs.remove('token');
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

  Future<void> _saveToken() async {
    if (_token != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);
    }
  }

  Future<void> loadUserFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user');
    final savedToken = prefs.getString('token');
    
    if (userJson != null) {
      _currentUser = UserModel.fromJson(jsonDecode(userJson));
      _token = savedToken;
      notifyListeners();
    }
  }
}
