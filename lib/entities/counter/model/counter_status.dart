import 'package:freezed_annotation/freezed_annotation.dart';

part 'counter_status.freezed.dart';

@freezed
sealed class CounterStatus with _$CounterStatus {
  const factory CounterStatus.stopped() = CounterStopped;
  const factory CounterStatus.starting() = CounterStarting;
  const factory CounterStatus.started() = CounterStarted;
  const factory CounterStatus.error(String message) = CounterStatusError;
}
