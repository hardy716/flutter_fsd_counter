import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../entities/counter/index.dart';

part 'counter_session_notifier.g.dart';

@Riverpod(keepAlive: true)
class CounterSessionNotifier extends _$CounterSessionNotifier {
  @override
  void build() {}

  Future<void> start() async {
    final status = ref.read(counterStatusProvider.notifier);
    status.markStarting();

    try {
      await _initializeCounter();
      await ref.read(counterApiProvider).getCounter();
      await _loadSettings();

      status.markStarted();
    } catch (e) {
      status.markError(e.toString());
    }
  }

  void stop() {
    ref.read(counterStatusProvider.notifier).markStopped();
  }

  // Placeholder hooks — real init/settings logic would go here.
  Future<void> _initializeCounter() =>
      Future.delayed(const Duration(milliseconds: 800));
  Future<void> _loadSettings() =>
      Future.delayed(const Duration(milliseconds: 200));
}
