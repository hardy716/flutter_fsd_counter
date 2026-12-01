// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_state_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CounterStateNotifier)
final counterStateProvider = CounterStateNotifierProvider._();

final class CounterStateNotifierProvider
    extends $NotifierProvider<CounterStateNotifier, CounterState> {
  CounterStateNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'counterStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$counterStateNotifierHash();

  @$internal
  @override
  CounterStateNotifier create() => CounterStateNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CounterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CounterState>(value),
    );
  }
}

String _$counterStateNotifierHash() =>
    r'a8eeadacaf9a6be730645d5cea7cfdc1d3b3944b';

abstract class _$CounterStateNotifier extends $Notifier<CounterState> {
  CounterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CounterState, CounterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CounterState, CounterState>,
              CounterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
