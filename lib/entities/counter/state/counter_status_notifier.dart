import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/counter_status.dart';

part 'counter_status_notifier.g.dart';

@riverpod
class CounterStatusNotifier extends _$CounterStatusNotifier {
  @override
  CounterStatus build() => const CounterStatus.stopped();

  void markStopped() => state = const CounterStatus.stopped();
  void markStarting() => state = const CounterStatus.starting();
  void markStarted() => state = const CounterStatus.started();
  void markError(String message) => state = CounterStatus.error(message);
}
