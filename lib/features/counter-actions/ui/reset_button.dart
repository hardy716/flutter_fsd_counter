import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../entities/counter/index.dart';
import '../../../shared/index.dart';
import '../model/counter_actions_notifier.dart';

class ResetButton extends ConsumerWidget {
  const ResetButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(counterStateProvider).isLoading;

    return AppButton.icon(
      onPressed: isLoading
          ? null
          : () => _confirmReset(
                context,
                onReset: () =>
                    ref.read(counterActionsProvider.notifier).reset(),
              ),
      icon: Icons.refresh,
      label: 'Reset',
      variant: AppButtonVariant.text,
    );
  }

  void _confirmReset(BuildContext context, {required VoidCallback onReset}) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Counter'),
        content: const Text('Are you sure you want to reset?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onReset();
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
