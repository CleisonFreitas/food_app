import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiCore {
  static const String baseUrl = 'http://localhost:81/api';
  static const String tokenKey = 'auth_token';

  static final ApiCore _instance = ApiCore._internal();
  factory ApiCore() => _instance;

  late final Dio dio;
  String? _token;

  ApiCore._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Accept': 'application/json'},
      ),
    );

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        if (_token == null) {
          final prefs = await SharedPreferences.getInstance();
          _token = prefs.getString(tokenKey);
        }
        if (_token != null) {
          options.headers['Authorization'] = 'Bearer $_token';
        }
        return handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          await clearToken();

          return handler.next(error);
        }
        return handler.next(error);
      },
    ));
  }

  /// Load token from SharedPreferences
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(tokenKey);
  }

  Future<void> saveToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(tokenKey, token);
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(tokenKey);
    _token = null;
  }

  bool get isAuthenticated => _token != null;
  String? get token => _token;
}
