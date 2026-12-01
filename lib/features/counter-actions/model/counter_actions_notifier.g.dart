// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_actions_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CounterActionsNotifier)
final counterActionsProvider = CounterActionsNotifierProvider._();

final class CounterActionsNotifierProvider
    extends $NotifierProvider<CounterActionsNotifier, void> {
  CounterActionsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'counterActionsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$counterActionsNotifierHash();

  @$internal
  @override
  CounterActionsNotifier create() => CounterActionsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$counterActionsNotifierHash() =>
    r'4fda5640bd3727c6831c9305870e11380d69ccda';

abstract class _$CounterActionsNotifier extends $Notifier<void> {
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
