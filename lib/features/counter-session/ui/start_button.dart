import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../entities/counter/index.dart';
import '../../../shared/index.dart';
import '../model/counter_session_notifier.dart';

class StartButton extends ConsumerWidget {
  const StartButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(counterStatusProvider);
    final session = ref.read(counterSessionProvider.notifier);

    return switch (status) {
      CounterStopped() => AppButton.icon(
          onPressed: session.start,
          icon: Icons.play_arrow,
          label: 'Start Counter',
        ),
      CounterStarting() => const AppButton(
          onPressed: null,
          icon: Icons.hourglass_empty,
          child: Text('Starting...'),
        ),
      CounterStarted() => const SizedBox.shrink(),
      CounterStatusError() => AppButton.icon(
          onPressed: session.start,
          icon: Icons.refresh,
          label: 'Retry',
        ),
    };
  }
}
