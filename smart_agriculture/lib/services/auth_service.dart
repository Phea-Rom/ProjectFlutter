import '../core/constants/api_urls.dart';
import 'api_service.dart';

class AuthService {
  // Login
  static Future<dynamic> login({
    required String email,
    required String password,
  }) async {
    final body = {'email': email, 'password': password};

    return await ApiService.postRequest(ApiUrls.login, body);
  }

  // Register
  static Future<dynamic> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    final body = {
      'name': name,
      'email': email,
      'password': password,
      'phone': phone,
    };

    return await ApiService.postRequest(ApiUrls.register, body);
  }
}
