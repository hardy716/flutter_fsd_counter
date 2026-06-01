import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio()
    ..options.baseUrl = 'https://jsonplaceholder.typicode.com'
    ..options.connectTimeout = const Duration(seconds: 5)
    ..options.receiveTimeout = const Duration(seconds: 3)
    ..interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));

  ref.onDispose(dio.close);
  return dio;
}
