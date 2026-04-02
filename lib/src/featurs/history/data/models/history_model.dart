class HistoryModel {
  final String scheduleId;
  final String appName;
  final String packageName;
  final DateTime scheduledTime;
  final DateTime executedAt;
  final bool wasSuccessful;
  final String note;

  HistoryModel({
    required this.scheduleId,
    required this.appName,
    required this.packageName,
    required this.scheduledTime,
    required this.executedAt,
    required this.wasSuccessful,
    required this.note,
  });

  factory HistoryModel.success({
    required String scheduleId,
    required String appName,
    required String packageName,
    required DateTime scheduledTime,
  }) {
    return HistoryModel(
      scheduleId: scheduleId,
      appName: appName,
      packageName: packageName,
      scheduledTime: scheduledTime,
      executedAt: DateTime.now(),
      wasSuccessful: true,
      note: 'Launched successfully',
    );
  }

  factory HistoryModel.failure({
    required String scheduleId,
    required String appName,
    required String packageName,
    required DateTime scheduledTime,
    required String errorMessage,
  }) {
    return HistoryModel(
      scheduleId: scheduleId,
      appName: appName,
      packageName: packageName,
      scheduledTime: scheduledTime,
      executedAt: DateTime.now(),
      wasSuccessful: false,
      note: errorMessage,
    );
  }

  Map<String, dynamic> toJson() => {
    'scheduleId': scheduleId,
    'appName': appName,
    'packageName': packageName,
    'scheduledTime': scheduledTime.toIso8601String(),
    'executedAt': executedAt.toIso8601String(),
    'wasSuccessful': wasSuccessful,
    'note': note,
  };
}
