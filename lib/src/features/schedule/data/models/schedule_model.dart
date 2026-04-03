// schedule_model.dart
// schedule_model.dart
enum RepeatType { once, daily, weekdays, weekends, custom }

class ScheduleModel {
  final String id;
  final int alarmId;
  final String appName;
  final String packageName;
  final DateTime scheduledTime;
  final String label;
  final bool isActive;
  final DateTime createdAt;
  final RepeatType repeatType;
  final List<int> selectedDays;

  ScheduleModel({
    required this.id,
    required this.alarmId,
    required this.appName,
    required this.packageName,
    required this.scheduledTime,
    required this.label,
    required this.isActive,
    required this.createdAt,
    this.repeatType = RepeatType.once,
    this.selectedDays = const [],
  });

  factory ScheduleModel.create({
    required String appName,
    required String packageName,
    required DateTime scheduledTime,
    String label = '',
    RepeatType repeatType = RepeatType.once,
    List<int> selectedDays = const [],
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return ScheduleModel(
      id: now.toString(),
      alarmId: now % 100000,
      appName: appName,
      packageName: packageName,
      scheduledTime: scheduledTime,
      label: label,
      isActive: true,
      createdAt: DateTime.now(),
      repeatType: repeatType,
      selectedDays: selectedDays,
    );
  }

  DateTime? nextOccurrence() {
    final now = DateTime.now();
    final time = scheduledTime;

    switch (repeatType) {
      case RepeatType.once:
        return null;

      case RepeatType.daily:
        final todayAt = DateTime(
          now.year,
          now.month,
          now.day,
          time.hour,
          time.minute,
        );
        return todayAt.isAfter(now)
            ? todayAt
            : todayAt.add(const Duration(days: 1));

      case RepeatType.weekdays:
        return _nextDayIn([1, 2, 3, 4, 5], now, time);

      case RepeatType.weekends:
        return _nextDayIn([6, 7], now, time);

      case RepeatType.custom:
        if (selectedDays.isEmpty) return null;
        return _nextDayIn(selectedDays, now, time);
    }
  }

  DateTime _nextDayIn(List<int> days, DateTime now, DateTime time) {
    if (days.isEmpty)
      return now.add(
        const Duration(days: 1),
      ); // jodi kono din select na hoy tahole next din e schedule hobe
    for (int i = 1; i <= 7; i++) {
      final candidate = now.add(Duration(days: i));
      if (days.contains(candidate.weekday)) {
        return DateTime(
          candidate.year,
          candidate.month,
          candidate.day,
          time.hour,
          time.minute,
        );
      }
    }
    final fallback = now.add(const Duration(days: 7));
    return DateTime(
      fallback.year,
      fallback.month,
      fallback.day,
      time.hour,
      time.minute,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'appName': appName,
      'alarmId': alarmId,
      'packageName': packageName,
      'scheduledTime': scheduledTime.toIso8601String(),
      'label': label,
      'isActive': isActive,
      'repeatType': repeatType.name,
      'selectedDays': selectedDays,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
