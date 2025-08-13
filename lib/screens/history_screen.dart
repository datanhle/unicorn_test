import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/session.dart';
import '../services/storage_services.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  HistoryScreenState createState() => HistoryScreenState();
}

class HistoryScreenState extends State<HistoryScreen>
    with AutomaticKeepAliveClientMixin {
  late Future<List<Session>> _sessionsFuture;

  @override
  bool get wantKeepAlive => true; // keep state alive when switching tabs

  @override
  void initState() {
    super.initState();
    _sessionsFuture = _loadSessions();
  }

  Future<List<Session>> _loadSessions() async {
    final data = await StorageService.getSessions();
    return data.reversed.toList();
  }

  Future<void> _refresh() async {
    setState(() {
      _sessionsFuture = _loadSessions();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // required for AutomaticKeepAliveClientMixin
    return FutureBuilder<List<Session>>(
      future: _sessionsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error loading sessions"));
        }

        final sessions = snapshot.data ?? [];
        return RefreshIndicator(
          onRefresh: _refresh,
          child: sessions.isEmpty
              ? ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: const [
              SizedBox(
                height: 300,
                child: Center(child: Text("No sessions yet")),
              )
            ],
          )
              : ListView.builder(
            itemCount: sessions.length,
            itemBuilder: (context, index) =>
                _buildSessionTile(sessions[index]),
          ),
        );
      },
    );
  }

  Widget _buildSessionTile(Session session) {
    final time = DateFormat.Hm().format(session.completedAt);
    final duration = session.formattedDuration;
    return ListTile(
      title: Text(session.name),
      subtitle: Text("Completed at $time — Duration: $duration"),
    );
  }
}
