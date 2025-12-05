import 'package:http/http.dart' as http;
import 'dart:convert';

class AuthService {
  static String? token;

  Future<String?> login(String username, String password) async {
    final url = Uri.https('fakestoreapi.com', '/auth/login');
    final response = await http.post(
      url,
      body: jsonEncode({"username": username, "password": password}),
      headers: {"Content-Type": "application/json"},
    );
    print('Login response status: ${response.statusCode}');
    print('Login response body: ${response.body}');
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return data['token'];
    }
    return null;
  }

  bool isLoggedIn() {
    return token != null;
  }
}
