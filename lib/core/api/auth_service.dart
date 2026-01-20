import 'package:dio/dio.dart';
import 'dart:io';
import 'dart:developer';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../models/auth_user_model.dart';
import '../api_provider.dart';
import '../../utility/api_interceptor.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: dotenv.env['API_BASE_URL'] ?? 'http://127.0.0.1:9090',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {
      'Content-Type': 'application/json',
      'X-Platform': 'WORKDONE_MOBILE',
    },
  ));

  AuthService() {
    _dio.options.headers['content-type'] = 'application/json';
    _dio.options.headers['X-Platform'] =
        kIsWeb ? 'WORKDONE_WEB' : (Platform.isAndroid ? 'WORKDONE_ANDROID' : 'WORKDONE_IOS');
    
    if (kDebugMode) {
      _dio.interceptors.add(ApiInterceptor());
    }
  }

  Future<({AuthUserModel? user, String? error})> login({
    required String email,
    required String password,
  }) async {
    try {
      final payload = {
        'tenant_code': 'ORG-DEMO',
        'email': email,
        'password': password,
      };
      log('Request Payload: $payload');
      
      final response = await _dio.post('/v1/auth/login', data: payload);
      log('Response status: ${response.statusCode}');
      log('Response data: ${response.data}');

      if (response.statusCode == 200) {
        final data = response.data;
        
        final user = AuthUserModel(
          token: data['token'],
          id: data['user']['id']?.toString(),
          name: data['user']['name'],
          email: data['user']['email'],
          companyId: data['tenant']['id']?.toString(),
          companyName: data['tenant']['name'],
        );
        
        await user.save();
        return (user: user, error: null);
      }
      return (user: null, error: 'Unexpected response: ${response.statusCode}');
    } on DioException catch (e) {
      String message;
      if (e.type == DioExceptionType.connectionTimeout || 
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        message = 'Connection error. Is the server running at ${_dio.options.baseUrl}?';
      } else if (e.response != null) {
        // Show the actual error message from the server if possible
        final serverData = e.response?.data;
        if (serverData is Map) {
          message = serverData['message'] ?? serverData['error'] ?? 'Server error: ${e.response?.statusCode}';
        } else {
          message = 'Server error (${e.response?.statusCode}): ${e.response?.data.toString().take(100)}';
        }
      } else {
        message = e.message ?? 'An unknown error occurred';
      }
      log('Login error: $message');
      return (user: null, error: message);
    } catch (e) {
      log('Unexpected login error: $e');
      return (user: null, error: 'An unexpected error occurred: $e');
    }
  }
}

extension StringExtension on String {
  String take(int n) => length > n ? substring(0, n) : this;
}
