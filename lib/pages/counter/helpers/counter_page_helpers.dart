import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../features/counter-session/index.dart';

class CounterPageHelpers {
  static void showInfoDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Information'),
        content: const Text(
          'This counter uses the following packages:\n\n'
          '• Riverpod: State Management\n'
          '• Go Router: Routing\n'
          '• Freezed: Immutable Objects\n'
          '• Dio: HTTP Client',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  static void stopCounter(WidgetRef ref) {
    ref.read(counterSessionProvider.notifier).stop();
  }
}
