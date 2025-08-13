class Session {
  final String name;
  final int duration;
  final DateTime completedAt;
  final DateTime createdAt;

  Session( {
    required this.name,
    required this.duration,
    required this.completedAt,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "duration": duration,
    "completedAt": completedAt.toIso8601String(),
    "createdAt": createdAt.toIso8601String(),
  };

  static Session fromJson(Map<String, dynamic> json) => Session(
    name: json["name"],
    duration: json["duration"],
    completedAt: DateTime.parse(json["completedAt"]),
    createdAt: DateTime.parse(json["createdAt"]),
  );

  /// Duration in seconds (computed property)
  int get durationInSeconds => completedAt.difference(createdAt).inSeconds;

  /// Human-readable format like "1 min 5 seconds"
  String get formattedDuration {
    final minutes = durationInSeconds ~/ 60;
    final seconds = durationInSeconds % 60;

    final minutePart = minutes > 0 ? '$minutes min${minutes > 1 ? 's' : ''}' : '';
    final secondPart = seconds > 0 ? '$seconds second${seconds > 1 ? 's' : ''}' : '';

    if (minutePart.isNotEmpty && secondPart.isNotEmpty) {
      return '$minutePart $secondPart';
    } else if (minutePart.isNotEmpty) {
      return minutePart;
    } else {
      return secondPart;
    }
  }

}
