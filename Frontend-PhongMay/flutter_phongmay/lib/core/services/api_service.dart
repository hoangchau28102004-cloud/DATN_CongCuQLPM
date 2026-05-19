// File: lib/core/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Thay đổi IP này thành IP máy tính chạy Backend Node.js khi test thiết bị thật
  static const String baseUrl = 'http://localhost:3000/api';
  static String? token; // Lưu mã token đăng nhập sau khi xác thực

  static Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // Hàm gọi API lấy dữ liệu (GET)
  /// Gọi API `GET` tới `baseUrl + endpoint`.
  /// Trả về `http.Response` cho caller xử lý (status code, body, v.v.).
  static Future<http.Response> get(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');
    return await http.get(url, headers: _getHeaders());
  }

  // Hàm gửi dữ liệu lên Server (POST)
  /// Gọi API `POST` với `body` JSON.
  static Future<http.Response> post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final url = Uri.parse('$baseUrl$endpoint');
    return await http.post(url, headers: _getHeaders(), body: jsonEncode(body));
  }
}
