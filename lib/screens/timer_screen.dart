import 'dart:async';
import 'package:flutter/material.dart';
import '../models/session.dart';
import '../services/storage_services.dart';
import '../widgets/progress_ring.dart';
import '../widgets/session_name_dialog.dart';

class TimerScreen extends StatefulWidget {
  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int totalSeconds = 300; // 5 minutes
  int remainingSeconds = 300;
  Timer? _timer;
  String? sessionName;
  late DateTime createdAt;

  void startTimer() {
    if (_timer != null && _timer!.isActive) return;

    if (sessionName == null) {
      _askSessionName();
      return;
    }

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() => remainingSeconds--);
      } else {
        timer.cancel();
        _saveSession();
      }
    });
  }

  void _askSessionName() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => SessionNameDialog(),
    );
    if (name != null && name.isNotEmpty) {
      setState(() {
        sessionName = name;
        createdAt = DateTime.now();
      });
      startTimer();
    }
  }

  void pauseTimer() {
    _timer?.cancel();
  }

  void resetTimer() {
    _timer?.cancel();
    setState(() {
      remainingSeconds = totalSeconds;
    });
  }

  void _saveSession() async {
    final session = Session(
      name: sessionName ?? "Unnamed Task",
      duration: totalSeconds,
      completedAt: DateTime.now(),
      createdAt: createdAt,
    );
    await StorageService.saveSession(session);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Session saved!")),
    );

    setState(() {
      sessionName = null;
      remainingSeconds = totalSeconds;
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = 1 - (remainingSeconds / totalSeconds);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ProgressRing(progress: progress, timeLeft: remainingSeconds),
        SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: startTimer, child: Text("Start")),
            SizedBox(width: 10),
            ElevatedButton(onPressed: pauseTimer, child: Text("Pause")),
            SizedBox(width: 10),
            ElevatedButton(onPressed: resetTimer, child: Text("Reset")),
          ],
        )
      ],
    );
  }
}
