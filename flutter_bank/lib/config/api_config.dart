class ApiConfig {
  // Base URL - ganti dengan IP komputer lu kalau mau test di device fisik
  // Untuk emulator Android: 10.0.2.2:8000
  // Untuk emulator iOS: localhost:8000
  // Untuk device fisik: 192.168.x.x:8000 (IP komputer lu)
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  
  // Auth endpoints
  static const String register = '/register';
  static const String login = '/login';
  
  // User endpoints
  static String getUser(String userId) => '/users/$userId';
  static String updateUser(String userId) => '/users/$userId';
  
  // Transaction endpoints
  static String getTransactions(String userId) => '/transactions/$userId';
  static const String createTransaction = '/transactions';
  
  // Headers
  static Map<String, String> headers({String? token}) {
    final Map<String, String> header = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    
    if (token != null) {
      header['Authorization'] = 'Bearer $token';
    }
    
    return header;
  }
}
