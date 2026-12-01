import 'package:material_ui/material_ui.dart';

class HomePageHelpers {
  static void showArchitectureInfoDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Feature-Sliced Design'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('The structure of this app:'),
              SizedBox(height: 8),
              Text('• Shared: Common components'),
              Text('• Entities: Business model + read'),
              Text('• Features: Mutations (CUD) per slice'),
              Text('• Widgets: Cross-feature UI'),
              Text('• Pages: Route composition'),
              SizedBox(height: 16),
              Text(
                'Slices are domain-oriented; '
                'each layer has a clear responsibility.',
              ),
            ],
          ),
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
}
