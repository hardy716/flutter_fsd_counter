import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../shared/index.dart';
import '../model/counter.dart';

part 'counter_api.g.dart';

@Riverpod(keepAlive: true)
CounterApi counterApi(Ref ref) {
  final dio = ref.watch(dioProvider);
  return CounterApi(dio);
}

class CounterApi {
  // ignore: unused_field
  final Dio _dio;

  // Mock-only persisted state. Real implementation would rely on backend.
  int _value = 0;

  CounterApi(this._dio);

  Future<Counter> getCounter() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return Counter(
      value: _value,
      lastAction: 'initialized',
      lastUpdated: DateTime.now(),
    );
  }

  Future<Counter> updateCounter(String action) async {
    await Future.delayed(const Duration(milliseconds: 300));

    // In practice:
    // final response = await _dio.post('/counter', data: {'action': action});

    switch (action) {
      case 'increment':
        _value++;
      case 'decrement':
        _value--;
      case 'reset':
        _value = 0;
      default:
        throw Exception('Unsupported action: $action');
    }

    return Counter(
      value: _value,
      lastAction: action,
      lastUpdated: DateTime.now(),
    );
  }
}
