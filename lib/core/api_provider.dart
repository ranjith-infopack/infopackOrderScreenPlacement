import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:workdone/response_handlers/enquiries_response.dart';
import 'package:workdone/response_handlers/subscription_response.dart';
import '../response_handlers/generic_response.dart';
import '../utility/api_interceptor.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:uuid/uuid.dart';

import '../models/auth_user_model.dart';
import '../response_handlers/login_response.dart';
import '../response_handlers/setup_response.dart';

class ApiProvider {
  late Dio _dio;
  String apiBaseUrl = dotenv.env['API_BASE_URL'] ?? 'http://192.168.1.7:9090';

  ApiProvider() {
    BaseOptions options = BaseOptions(
      receiveTimeout: const Duration(seconds: 300),
      connectTimeout: const Duration(seconds: 300),
    );

    _dio = Dio(options);

    loadCustomHeaders();
    loadAuthorizationHeader();

    if (kDebugMode) {
      _dio.interceptors.add(ApiInterceptor());
    }
  }

  Future<void> loadCustomHeaders() async {
    final packageInfo = await PackageInfo.fromPlatform();
    _dio.options.headers['content-type'] = 'application/json';
    _dio.options.headers['X-Platform'] =
        Platform.isAndroid ? 'WORKDONE_ANDROID' : 'WORKDONE_IOS';
    // _dio.options.headers['x-platform-os'] =
    //     Platform.isAndroid ? 'ANDROID' : 'iOS';
    // _dio.options.headers['x-app-version-name'] = packageInfo.version;
    // _dio.options.headers['x-app-version-code'] = packageInfo.buildNumber;
    // _dio.options.headers['x-language'] = 'en';
    // _dio.options.headers['x-request-id'] = const Uuid().v4();
    // _dio.options.headers['x-ip'] = '';
    // _dio.options.headers['x-device-id'] = '';
  }

  Future<void> loadAuthorizationHeader() async {
    AuthUserModel? user = await AuthUserModel.get();
    if (user != null) {
      _dio.options.headers['Authorization'] = 'Bearer ${user.token!}';
    }
  }

  Future<SetupResponse> setup(Map<String, dynamic>? request) async {
    AuthUserModel? user = await AuthUserModel.get();
    if (user != null) {
      _dio.options.headers['Authorization'] = 'Bearer ${user.token!}';
    }
    try {
      Response response = await _dio.post(_getUrl('/v1/setup'), data: request);
      if (response.statusCode == 200) {
        Map<String, dynamic> map = response.data;
        print("map['data'] :: ${map['data']}");
        return SetupResponse.fromMap(map['data']);
      } else {
        return SetupResponse.withError(false, 'Different response code');
      }
    } catch (error) {
      return SetupResponse.withError(false, _handleError(error)!);
    }
  }

  Future<LoginResponse> login(Map<String, dynamic>? request) async {
    try {
      Response response =
          await _dio.post(_getUrl('/v1/auth/login-with-otp'), data: request);

      Map<String, dynamic> map = response.data;

      if (response.statusCode == 200 || response.statusCode == 422) {
        return LoginResponse.fromMap(map);
      }

      return LoginResponse.withError(false, 'Different response code');
    } catch (error) {
      return LoginResponse.withError(false, _handleError(error)!);
    }
  }

  Future<SubscriptionResponse> subscriptions() async {
    try {
      AuthUserModel? user = await AuthUserModel.get();
      if (user != null) {
        _dio.options.headers['Authorization'] = 'Bearer ${user.token!}';
      }

      Response response = await _dio
          .get(_getUrl('/v1/company/${user?.companyId}/subscription'));

      Map<String, dynamic> map = response.data;

      if (response.statusCode == 200 || response.statusCode == 422) {
        return SubscriptionResponse.fromMap(map['data']);
      }

      return SubscriptionResponse.withError(false, 'Different response code');
    } catch (error) {
      return SubscriptionResponse.withError(false, _handleError(error)!);
    }
  }

  Future<EnquiresResponse> getEnquiries() async {
    // try {
    AuthUserModel? user = await AuthUserModel.get();
    if (user != null) {
      _dio.options.headers['Authorization'] = 'Bearer ${user.token!}';
    }

    Response response =
        await _dio.get(_getUrl('/v1/company/${user?.companyId}/enquires'));

    Map<String, dynamic> map = response.data;

    if (response.statusCode == 200 || response.statusCode == 422) {
      return EnquiresResponse.fromMap(map['data']);
    }

    return EnquiresResponse.withError(false, 'Different response code');
    // } catch (error) {
    //   return SubscriptionResponse.withError(false, _handleError(error)!);
    // }
  }

  Future<LoginResponse> register(Map<String, dynamic>? request) async {
    try {
      Response response =
          await _dio.post(_getUrl('/v1/company'), data: request);

      Map<String, dynamic> map = response.data;

      if (response.statusCode == 200 || response.statusCode == 422) {
        return LoginResponse.fromMap(map);
      }

      return LoginResponse.withError(false, 'Different response code');
    } catch (error) {
      return LoginResponse.withError(false, _handleError(error)!);
    }
  }

  Future<GenericResponse> updateEnquiry(Map<String, dynamic>? request) async {
    try {
      AuthUserModel? user = await AuthUserModel.get();
      if (user != null) {
        _dio.options.headers['Authorization'] = 'Bearer ${user.token!}';
      }

      Response response = await _dio.post(
          _getUrl('/v1/company/${user?.companyId}/enquiry'),
          data: request);

      Map<String, dynamic> map = response.data;

      if (response.statusCode == 200) {
        return GenericResponse.withSuccess(true, map['message']);
      }

      return GenericResponse.withError(false, 'Different response code');
    } catch (error) {
      return GenericResponse.withError(false, _handleError(error)!);
    }
  }

  Future<GenericResponse> fetchMessage(String agentId) async {
    try {
      AuthUserModel? user = await AuthUserModel.get();
      if (user != null) {
        _dio.options.headers['Authorization'] = 'Bearer ${user.token!}';
      }

      Response response =
          await _dio.get(_getUrl('/v1/alphabet/message/$agentId'));

      Map<String, dynamic> map = response.data;

      if (response.statusCode == 200) {
        return GenericResponse.withSuccess(true, map['message']);
      }

      return GenericResponse.withError(false, 'Different response code');
    } catch (error) {
      return GenericResponse.withError(false, _handleError(error)!);
    }
  }

  Future<GenericResponse> updateAgentCredentials(
      Map<String, dynamic>? request) async {
    try {
      AuthUserModel? user = await AuthUserModel.get();
      if (user != null) {
        _dio.options.headers['Authorization'] = 'Bearer ${user.token!}';
      }

      Response response = await _dio.post(
          _getUrl('/v1/company/${user?.companyId}/google-oauth'),
          data: request);

      Map<String, dynamic> map = response.data;

      if (response.statusCode == 200) {
        return GenericResponse.withSuccess(true, map['message']);
      }

      return GenericResponse.withError(false, 'Different response code');
    } catch (error) {
      return GenericResponse.withError(false, _handleError(error)!);
    }
  }

  // http://localhost:9090/v1/alphabet/message/:agentId

  String? _handleError(error) {
    log('error.response :: $error');
    String? errorDescription = "";
    if (error is DioException) {
      DioException dioError = error;
      if (error.response != null && error.response!.statusCode == 422) {
        Map<String, dynamic> data = error.response!.data;
        debugPrint('data :: $data');
        errorDescription = data['error'] ?? data['data'];
      } else {
        debugPrint('dioError.type :: ${dioError.type}');
        switch (dioError.type) {
          case DioExceptionType.cancel:
            errorDescription = "Request to API server was cancelled";
            break;
          case DioExceptionType.connectionTimeout:
            errorDescription = "Connection timeout with API server";
            break;
          case DioExceptionType.unknown:
            errorDescription =
                "Connection to API server failed due to internet connection";
            break;
          case DioExceptionType.receiveTimeout:
            errorDescription = "Receive timeout in connection with API server";
            break;
          case DioExceptionType.badResponse:
            errorDescription =
                "Received invalid status code: ${dioError.response!.statusCode}";
            break;
          case DioExceptionType.sendTimeout:
            errorDescription = "Send timeout in connection with API server";
            break;
          case DioExceptionType.badCertificate:
            errorDescription = "Certificate error";
            break;
          case DioExceptionType.connectionError:
            errorDescription = "Certificate error";
            break;
        }
      }
    } else {
      errorDescription = "Unexpected error occurred";
    }
    return errorDescription;
  }

  String _getUrl(String endpoint) {
    return apiBaseUrl + endpoint;
  }
}
