import 'package:flutter/material.dart';

class ProgressRing extends StatelessWidget {
  final double progress;
  final int timeLeft;

  const ProgressRing({required this.progress, required this.timeLeft});

  @override
  Widget build(BuildContext context) {
    final minutes = (timeLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (timeLeft % 60).toString().padLeft(2, '0');

    return SizedBox(
      width: 200,
      height: 200,
      child: Column(
        children: [
          Text("$minutes:$seconds", style: TextStyle(fontSize: 32)),
          CircularProgressIndicator(
            value: progress,
            strokeWidth: 10,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
        ],
      ),
    );
  }
}
