import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Api {
  static String baseUrl = 'http://127.0.0.1:3000';
  static String? token;
  static Map<String, dynamic>? user;

  static bool get isAdministrative => user?['admin_type'] == 'administrative';

  static Future<void> loadServer() async {
    final p = await SharedPreferences.getInstance();
    baseUrl = p.getString('server') ?? baseUrl;
  }

  static Future<void> saveServer(String url) async {
    baseUrl = url.trim().replaceAll(RegExp(r'/+$'), '');
    final p = await SharedPreferences.getInstance();
    await p.setString('server', baseUrl);
  }

  static Future<dynamic> call(String method, String path, [Map<String, dynamic>? body]) async {
    final uri = Uri.parse('$baseUrl$path');
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    http.Response r;
    try {
      final req = http.Request(method, uri)..headers.addAll(headers);
      if (body != null) req.body = jsonEncode(body);
      r = await http.Response.fromStream(await req.send().timeout(const Duration(seconds: 15)));
    } catch (_) {
      throw 'Cannot reach server';
    }
    final data = jsonDecode(r.body);
    if (r.statusCode >= 400) throw (data is Map ? data['error'] : null) ?? 'Error ${r.statusCode}';
    return data;
  }

  static Future<Map<String, dynamic>> sendOtp(String email, String role) async =>
      Map<String, dynamic>.from(await call('POST', '/auth/send-otp', {'email': email, 'role': role}));

  static Future<Map<String, dynamic>> forgotOtp(String email, String role) async =>
      Map<String, dynamic>.from(await call('POST', '/auth/forgot-otp', {'email': email, 'role': role}));

  static Future<void> resetPassword(String email, String otp, String pw, String role) async {
    await call('POST', '/auth/reset-password', {'email': email, 'otp': otp, 'password': pw, 'role': role});
  }

  static Future<List> halls() async => await call('GET', '/halls');

  static Future<void> login(String email, String pw, String role,
      {String? name, String? otp, int? hallId, String? adminType}) async {
    final d = name == null
        ? await call('POST', '/auth/login', {'email': email, 'password': pw, 'role': role})
        : await call('POST', '/auth/register', {
            'email': email, 'password': pw, 'name': name, 'otp': otp, 'role': role,
            'hall_id': hallId, 'admin_type': ?adminType,
          });
    token = d['token'];
    user = d['user'];
  }

  static void logout() {
    token = null;
    user = null;
  }
}
