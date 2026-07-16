import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mobile_layout/api/api.dart';
import 'package:mobile_layout/model/check_in_model.dart';
import 'package:mobile_layout/model/chek_out_model.dart';
import 'package:mobile_layout/model/login_model.dart';
import 'package:mobile_layout/model/profile_model.dart';
import 'package:mobile_layout/model/register_model.dart';

class AuthService {
  Future<RegisterResponse> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('${Endpoint.baseUrlApi}/api/register'),
      headers: {'Accept': 'application/json'},
      body: {'name': name, 'email': email, 'password': password},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return RegisterResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        'Gagal Registrasi ${jsonDecode(response.body)['message']}',
      );
    }
  }

  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('${Endpoint.baseUrlApi}/api/login'),
      headers: {'Accept': 'application/json'},
      body: {'email': email, 'password': password},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return LoginResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal Login ${jsonDecode(response.body)['message']}');
    }
  }

  Future<ProfileResponse> getProfile(String? token) async {
    final response = await http.get(
      Uri.parse('${Endpoint.baseUrlApi}/api/profile'),
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return ProfileResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(
        'Gagal ambil profile ${jsonDecode(response.body)['message']}',
      );
    }
  }

  Future<CheckInResponse> checkin({
    required double lat,
    required double lng,
    required String address,
    required String? token,
  }) async {
    final url = Uri.parse('${Endpoint.baseUrlApi}/api/absen/check-in');

    final response = await http.post(
      url,
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
      body: {
        'check_in_lat': '$lat',
        'check_in_lng': '$lng',
        'check_in_location': '$lat, $lng',
        'check_in_address': address,
      },
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      try {
        return CheckInResponse.fromJson(jsonDecode(response.body));
      } catch (e) {
        throw Exception('Format data tidak valid.');
      }
    } else {
      throw Exception(
        _extractErrorMessage(response.body, 'Check-in gagal. Coba lagi.'),
      );
    }
  }

  Future<CheckOutResponse> checkout({
    required double lat,
    required double lng,
    required String address,
    required String? token,
  }) async {
    final url = Uri.parse('${Endpoint.baseUrlApi}/api/absen/check-out');

    final response = await http.post(
      url,
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
      body: {
        'check_out_lat': '$lat',
        'check_out_lng': '$lng',
        'check_out_location': '$lat, $lng',
        'check_out_address': address,
      },
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      try {
        return CheckOutResponse.fromJson(jsonDecode(response.body));
      } catch (e) {
        throw Exception('Format data tidak valid.');
      }
    } else {
      throw Exception(
        _extractErrorMessage(response.body, 'Check-out gagal. Coba lagi.'),
      );
    }
  }

  String _extractErrorMessage(String body, String fallback) {
    try {
      final decoded = jsonDecode(body);
      final message = decoded['message'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
    } catch (_) {}
    return fallback;
  }
}
