import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/index.dart';
import '../model/counter.dart';
import '../model/counter_state.dart';
import '../state/counter_state_notifier.dart';

class CounterDisplay extends ConsumerWidget {
  const CounterDisplay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterState = ref.watch(counterStateProvider);

    return switch (counterState) {
      CounterInitial() => const LoadingView(message: 'Initializing...'),
      CounterLoading() => const LoadingView(message: 'Processing...'),
      CounterLoaded(:final counter) => _LoadedView(counter: counter),
      CounterError(:final message) => _ErrorView(message: message),
    };
  }
}

class _LoadedView extends StatelessWidget {
  final Counter counter;
  const _LoadedView({required this.counter});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 16,
      children: [
        Text('Counter is...', style: theme.textTheme.titleMedium),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: primary.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Text(
            '${counter.value}',
            style: theme.textTheme.displayLarge
                ?.copyWith(color: primary, fontWeight: FontWeight.bold),
          ),
        ),
        Text(
          counter.displayText,
          style: theme.textTheme.titleMedium?.copyWith(
            color: counter.isPositive
                ? Colors.green
                : counter.isNegative
                    ? Colors.orange
                    : theme.textTheme.bodyMedium?.color,
          ),
        ),
        if (counter.lastAction.isNotEmpty && counter.lastUpdated != null)
          Text(
            'Last action: ${counter.lastAction}'
            '\nUpdated: ${_formatTime(counter.lastUpdated!)}',
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
      ],
    );
  }

  String _formatTime(DateTime time) {
    final hh = time.hour.toString().padLeft(2, '0');
    final mm = time.minute.toString().padLeft(2, '0');
    final ss = time.second.toString().padLeft(2, '0');
    return '$hh:$mm:$ss';
  }
}

class _ErrorView extends ConsumerWidget {
  final String message;
  const _ErrorView({required this.message});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.error_outline, color: Colors.red, size: 64),
        const SizedBox(height: 16),
        Text('Error!', style: theme.textTheme.titleLarge),
        const SizedBox(height: 8),
        Text(message,
            style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () =>
              ref.invalidate(counterStateProvider),
          icon: const Icon(Icons.refresh),
          label: const Text('Try again'),
        ),
      ],
    );
  }
}
