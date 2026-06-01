import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../api/counter_api.dart';
import '../model/counter.dart';
import '../model/counter_state.dart';

part 'counter_state_notifier.g.dart';

@riverpod
class CounterStateNotifier extends _$CounterStateNotifier {
  @override
  CounterState build() {
    _bootstrap();
    return const CounterState.initial();
  }

  Future<void> _bootstrap() async {
    final api = ref.read(counterApiProvider);
    state = const CounterState.loading();
    try {
      state = CounterState.loaded(await api.getCounter());
    } catch (e) {
      state = CounterState.error(e.toString());
    }
  }

  void markLoading() => state = const CounterState.loading();
  void markLoaded(Counter counter) => state = CounterState.loaded(counter);
  void markError(String message) => state = CounterState.error(message);
}
