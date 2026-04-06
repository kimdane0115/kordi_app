import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repository/local_repository.dart';

const String kordiBaseUrl = 'https://stagekordi-api.silveredu.net/api/app/v1';

T callApi<T>(Ref ref, String endPoint, T Function(Dio) callDataSource) {
  final dio = handleDio(ref, endPoint);
  final client = callDataSource(dio);
  return client;
}

Dio handleDio(Ref ref, String endPoint) {
  // dio 정의
  final dio = Dio();

  // 토큰
  String? accessToken = ref.watch(localRepositoryProvider).getAccessToken();
  // 리프레시 토큰
  String? refreshToken = ref.watch(localRepositoryProvider).getRefreshToken();

  // dio 설정
  dio.options.baseUrl = endPoint;

  // baseUrl api 호출시에만 token 추가
  dio.options.headers["Authorization"] = 'Bearer $accessToken';
  dio.options.headers["Content-Type"] = 'application/json';
  dio.options.headers["Accept"] = 'application/json';

  dio.options.connectTimeout = const Duration(seconds: 30);
  dio.options.receiveTimeout = const Duration(seconds: 30);

  // dio interceptor 추가
  dio.interceptors.add(
    QueuedInterceptorsWrapper(
      onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
        return handler.next(options);
      },
      onResponse: (Response response, ResponseInterceptorHandler handler) {
        if (response.data!['status']) {
          return handler.next(response);
        } else {
          final newError = DioException(
            requestOptions: response.requestOptions,
            response: response,
            message: response.data!['message'],
            error: response.data!['resultCode'],
          );
          return handler.reject(newError, true);
        }
      },
      onError: (DioException err, handler) async {
        int statusCode = err.response?.statusCode ?? 0;

        if (statusCode == 401 && refreshToken != null) {
          // TODO: 토큰 재발급 로직 구현
          return handler.next(err);
        }

        return handler.next(err);
      },
    ),
  );

  if (kDebugMode) {
    dio.interceptors.add(CustomLogInterceptor());
  }

  return dio;
}

class CustomLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    debugPrint('REQUEST[${options.method}] => PATH: ${options.path}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    debugPrint('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint('ERROR[${err.response?.statusCode}] => ${err.error}: ${err.message}');
    super.onError(err, handler);
  }
}
