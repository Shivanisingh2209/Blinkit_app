
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  // Android Emulator -> Spring Boot Backend
  static const String baseUrl = 'http://10.0.2.2:8080/api';

  // Registration OTP
  static Future<Map<String, dynamic>> sendRegisterOtp({
    required String name,
    required String phoneNumber,
  }) async {

    final response = await http.post(
      Uri.parse('$baseUrl/auth/register/send-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'phoneNumber': phoneNumber,
      }),
    );

    return _handleResponse(response);
  }

  // Verify Registration OTP
  static Future<Map<String, dynamic>> verifyRegisterOtp({
    required String name,
    required String phoneNumber,
    required String otp,
  }) async {

    final uri = Uri.parse(
      '$baseUrl/auth/register/verify-otp',
    ).replace(queryParameters: {'name': name});

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'phoneNumber': phoneNumber,
        'otp': otp,
      }),
    );

    return _handleResponse(response);
  }

  // Login OTP
  static Future<Map<String, dynamic>> sendLoginOtp({
    required String phoneNumber,
  }) async {

    final response = await http.post(
      Uri.parse('$baseUrl/auth/login/send-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'phoneNumber': phoneNumber,
      }),
    );

    return _handleResponse(response);
  }

  // Verify Login OTP
  static Future<Map<String, dynamic>> verifyLoginOtp({
    required String phoneNumber,
    required String otp,
  }) async {

    final response = await http.post(
      Uri.parse('$baseUrl/auth/login/verify-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'phoneNumber': phoneNumber,
        'otp': otp,
      }),
    );

    return _handleResponse(response);
  }

  static Map<String, dynamic> _handleResponse(
      http.Response response) {

    final data = jsonDecode(response.body);

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      return Map<String, dynamic>.from(data);
    }

    throw Exception(
        data['message'] ?? 'Something went wrong'
    );
  }
}
