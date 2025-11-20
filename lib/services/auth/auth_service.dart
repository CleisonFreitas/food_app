import 'package:dio/dio.dart';
import 'package:food_app/core/http/api_core.dart';

class AuthService {
  final _api = ApiCore();

  Future<Response> login(String email, String senha) async {
    final response = await _api.dio.post(
      '/auth/login',
      data: {'email': email, 'senha': senha},
    );
    if (response.statusCode == 200 && response.data['token'] != null) {
      await _api.saveToken(response.data['token']);
    }
    return response;
  }

  Future<Response> register(Map<String, dynamic> dados) async {
    final response = await _api.dio.post('/auth/register', data: dados);

    if (response.statusCode == 200 && response.data['token'] != null) {
      await _api.saveToken(response.data['token']);
    }
    return response;
  }

  Future<Response> logout() async {
    try {
      final response = await _api.dio.post('/auth/logout');
      await _api.clearToken();
      return response;
    } catch (e) {
      await _api.clearToken();
      rethrow;
    }
  }

  Future<bool> me() async {
    print("Base URL: ${_api.dio.options.baseUrl}");

    try {
      final response = await _api.dio.get('/auth/me');
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
