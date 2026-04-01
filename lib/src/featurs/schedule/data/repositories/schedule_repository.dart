import 'package:hive_flutter/hive_flutter.dart';

import '../../../../src_export.dart';

class ScheduleRepository {
  Box<ScheduleModel> get _scheduleBox =>
      Hive.box<ScheduleModel>(HiveBoxes.schedules);

  bool hasConflict(DateTime scheduledTime) {
    return _scheduleBox.values.any(
      (s) =>
          s.isActive &&
          s.scheduledTime.year == scheduledTime.year &&
          s.scheduledTime.month == scheduledTime.month &&
          s.scheduledTime.day == scheduledTime.day &&
          s.scheduledTime.hour == scheduledTime.hour &&
          s.scheduledTime.minute == scheduledTime.minute,
    );
  }

  Future<void> saveSchedule(ScheduleModel schedule) async {
    await _scheduleBox.put(schedule.id, schedule);
  }

  List<ScheduleModel> getActiveSchedules() {
    return _scheduleBox.values.where((s) => s.isActive).toList()
      ..sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
  }

  Future<void> cancelSchedule(String id) async {
    final schedule = _scheduleBox.get(id);
    if (schedule != null) {
      await _scheduleBox.put(
        id,
        ScheduleModel(
          id: schedule.id,
          appName: schedule.appName,
          packageName: schedule.packageName,
          scheduledTime: schedule.scheduledTime,
          label: schedule.label,
          isActive: false,
          createdAt: schedule.createdAt,
        ),
      );
    }
  }

  Future<void> deleteSchedule(String id) async {
    await _scheduleBox.delete(id);
  }
}
