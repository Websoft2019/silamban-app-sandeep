import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:scoring_game/helpers/api_request.dart';

Dio buildDioClient() {
  final dio = Dio(
    BaseOptions(
      baseUrl: APIRequest.baseURL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: APIRequest.defaultHeaders,
    ),
  );
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        options.headers.addAll(APIRequest.defaultHeaders);
        return handler.next(options);
      },
    ),
  );
  dio.interceptors.add(
    LogInterceptor(
      responseBody: true,
      requestBody: true,
      requestHeader: false,
      responseHeader: false,
      logPrint: (o) => debugPrint(o.toString()),
    ),
  );
  return dio;
}
