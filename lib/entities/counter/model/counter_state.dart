import 'package:freezed_annotation/freezed_annotation.dart';

import 'counter.dart';

part 'counter_state.freezed.dart';

@freezed
sealed class CounterState with _$CounterState {
  const factory CounterState.initial() = CounterInitial;
  const factory CounterState.loading() = CounterLoading;
  const factory CounterState.loaded(Counter counter) = CounterLoaded;
  const factory CounterState.error(String message) = CounterError;
}

extension CounterStateX on CounterState {
  bool get isLoading => this is CounterLoading;
  bool get hasData => this is CounterLoaded;

  Counter? get counter => switch (this) {
        CounterLoaded(:final counter) => counter,
        _ => null,
      };
}
