// schedule_model.dart

class ScheduleModel {
  final String id;
  final int alarmId;
  final String appName;
  final String packageName;
  final DateTime scheduledTime;
  final String label;
  final bool isActive;
  final DateTime createdAt;

  ScheduleModel({
    required this.id,
    required this.alarmId,
    required this.appName,
    required this.packageName,
    required this.scheduledTime,
    required this.label,
    required this.isActive,
    required this.createdAt,
  });

  factory ScheduleModel.create({
    required String appName,
    required String packageName,
    required DateTime scheduledTime,
    String label = '',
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
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'appName': appName,
      'alarmId': alarmId,
      'packageName': packageName,
      'scheduledTime': scheduledTime
          .toIso8601String(), // DateTime কে String বানাতে হয়
      'label': label,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
