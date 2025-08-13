import 'package:flutter/material.dart';

class SessionNameDialog extends StatefulWidget {
  @override
  State<SessionNameDialog> createState() => _SessionNameDialogState();
}

class _SessionNameDialogState extends State<SessionNameDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Name your session"),
      content: TextField(
        controller: _controller,
        decoration: InputDecoration(hintText: "Enter task name"),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text("Cancel")),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text("OK"),
        ),
      ],
    );
  }
}
