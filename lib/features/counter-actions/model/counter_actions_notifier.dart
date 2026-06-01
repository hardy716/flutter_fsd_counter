import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../entities/counter/index.dart';

part 'counter_actions_notifier.g.dart';

@Riverpod(keepAlive: true)
class CounterActionsNotifier extends _$CounterActionsNotifier {
  @override
  void build() {}

  Future<void> increment() => _perform('increment');
  Future<void> decrement() => _perform('decrement');
  Future<void> reset() => _perform('reset');

  Future<void> _perform(String action) async {
    final api = ref.read(counterApiProvider);
    final entity = ref.read(counterStateProvider.notifier);

    entity.markLoading();
    try {
      final counter = await api.updateCounter(action);
      entity.markLoaded(counter);
    } catch (e) {
      entity.markError(e.toString());
    }
  }
}
