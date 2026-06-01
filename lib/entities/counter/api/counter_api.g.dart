// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(counterApi)
final counterApiProvider = CounterApiProvider._();

final class CounterApiProvider
    extends $FunctionalProvider<CounterApi, CounterApi, CounterApi>
    with $Provider<CounterApi> {
  CounterApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'counterApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$counterApiHash();

  @$internal
  @override
  $ProviderElement<CounterApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CounterApi create(Ref ref) {
    return counterApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CounterApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CounterApi>(value),
    );
  }
}

String _$counterApiHash() => r'f65bea3bc5f6be9b38994b071a778f9d0ad193b0';
