class ScheduleModel {
  final String id;
  final String appName;
  final String packageName;
  final DateTime scheduledTime;
  final String label;
  final bool isActive;
  final DateTime createdAt;

  ScheduleModel({
    required this.id,
    required this.appName,
    required this.packageName,
    required this.scheduledTime,
    required this.label,
    required this.isActive,
    required this.createdAt,
  });

  //for new schedule
  factory ScheduleModel.create({
    required String appName,
    required String packageName,
    required DateTime scheduledTime,
    String label = '',
  }) {
    return ScheduleModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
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
      'packageName': packageName,
      'scheduledTime': scheduledTime
          .toIso8601String(), // DateTime কে String বানাতে হয়
      'label': label,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // for cancel
  ScheduleModel copyWith({bool? isActive}) {
    return ScheduleModel(
      id: id,
      appName: appName,
      packageName: packageName,
      scheduledTime: scheduledTime,
      label: label,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt,
    );
  }
}
