import 'dart:developer';
import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  final int _maxCharactersPerLine = 200;

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    log("--> START HTTP REQUEST");
    log("${options.method} ${options.path}");
    log("Content Type: ${options.contentType}");
    log("Request Data: ${options.data is FormData ? (options.data as FormData).fields : options.data}");
    log("Query Params: ${options.queryParameters}");
    log("Headers: ${options.headers}");
    log("--> END HTTP REQUEST");
    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log("<-- START HTTP RESPONSE");
    log("${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.path}");
    String responseAsString = response.data.toString();
    if (responseAsString.length > _maxCharactersPerLine) {
      int iterations =
          (responseAsString.length / _maxCharactersPerLine).floor();
      for (int i = 0; i <= iterations; i++) {
        int endingIndex = i * _maxCharactersPerLine + _maxCharactersPerLine;
        if (endingIndex > responseAsString.length) {
          endingIndex = responseAsString.length;
        }
        log(responseAsString.substring(i * _maxCharactersPerLine, endingIndex));
      }
    } else {
      log('${response.data}');
    }

    log("<-- END HTTP RESPONSE");
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log("<-- Error -->");
    log('${err.error}');
    log(err.message!);
    return super.onError(err, handler);
  }
}
