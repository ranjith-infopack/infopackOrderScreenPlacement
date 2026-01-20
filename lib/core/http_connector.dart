import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../core/constants.dart';
import '../core/core.dart';

class HttpConnector {
  static const tag = 'SkoolboxHttpConnector';

  HttpConnector() {
    _dio.interceptors.add(NetworkInterceptor());
  }

  final Dio _dio = Dio(BaseOptions(baseUrl: Constants.apiBaseUrl));

  Dio get dio => _dio;
}

class NetworkInterceptor extends LogInterceptor {
  static const tag = 'SkoolboxNetworkInterceptor';

  NetworkInterceptor() {
    super.responseBody = kDebugMode ? true : false;
    super.requestBody =  kDebugMode ? true : false;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // if (!Authentication.instance.isGuest) {
    //   options.headers['Authorization'] =
    //       'Bearer ' + Authentication.instance.user!.token!;
    // }

    options.headers['X-Version'] = Core.version;
    options.headers['X-Platform'] = Core.platform;
    options.headers['X-Lang'] = Core.language;

    super.onRequest(options, handler);
  }
}
