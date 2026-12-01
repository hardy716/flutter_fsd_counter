// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_status_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CounterStatusNotifier)
final counterStatusProvider = CounterStatusNotifierProvider._();

final class CounterStatusNotifierProvider
    extends $NotifierProvider<CounterStatusNotifier, CounterStatus> {
  CounterStatusNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'counterStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$counterStatusNotifierHash();

  @$internal
  @override
  CounterStatusNotifier create() => CounterStatusNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CounterStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CounterStatus>(value),
    );
  }
}

String _$counterStatusNotifierHash() =>
    r'68cc5bcbb4cc89c83b00a6bebf5006478fe247ab';

abstract class _$CounterStatusNotifier extends $Notifier<CounterStatus> {
  CounterStatus build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CounterStatus, CounterStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CounterStatus, CounterStatus>,
              CounterStatus,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
