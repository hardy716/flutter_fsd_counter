import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../entities/counter/index.dart';
import '../../../shared/index.dart';
import '../model/counter_actions_notifier.dart';

class IncrementButton extends ConsumerWidget {
  const IncrementButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(counterStateProvider).isLoading;

    return AppButton.icon(
      onPressed: isLoading
          ? null
          : () => ref.read(counterActionsProvider.notifier).increment(),
      icon: Icons.add,
      label: 'Increment',
    );
  }
}
