import 'package:flutter/material.dart';

class TimerControls extends StatelessWidget {
  final bool isRunning;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onReset;

  const TimerControls({
    super.key,
    required this.isRunning,
    required this.onStart,
    required this.onPause,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: isRunning ? null : onStart,
          child: const Text("Start"),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: isRunning ? onPause : null,
          child: const Text("Pause"),
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: onReset,
          child: const Text("Reset"),
        ),
      ],
    );
  }
}
