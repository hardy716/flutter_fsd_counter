// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_session_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CounterSessionNotifier)
final counterSessionProvider = CounterSessionNotifierProvider._();

final class CounterSessionNotifierProvider
    extends $NotifierProvider<CounterSessionNotifier, void> {
  CounterSessionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'counterSessionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$counterSessionNotifierHash();

  @$internal
  @override
  CounterSessionNotifier create() => CounterSessionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$counterSessionNotifierHash() =>
    r'99f683503a9152402abf67766ac593caae386dfb';

abstract class _$CounterSessionNotifier extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
