import 'package:material_ui/material_ui.dart';

import '../../../features/counter-actions/index.dart';

class CounterControls extends StatelessWidget {
  const CounterControls({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 16,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            DecrementButton(),
            IncrementButton(),
          ],
        ),
        ResetButton(),
      ],
    );
  }
}
