import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'dart:developer';
import '../../../../src_export.dart';

class ScheduleRepository {
  Box<ScheduleModel> get _scheduleBox =>
      Hive.box<ScheduleModel>(HiveBoxes.schedules);

  bool hasConflict(DateTime scheduledTime, {String? excludeId}) {
    return _scheduleBox.values.any(
      (s) =>
          s.isActive &&
          s.id != excludeId &&
          s.scheduledTime.year == scheduledTime.year &&
          s.scheduledTime.month == scheduledTime.month &&
          s.scheduledTime.day == scheduledTime.day &&
          s.scheduledTime.hour == scheduledTime.hour &&
          s.scheduledTime.minute == scheduledTime.minute,
    );
  }

  Future<void> saveSchedule(ScheduleModel schedule) async {
    await _scheduleBox.put(schedule.id, schedule);
    final success = await AlarmService.scheduleAlarm(
      alarmId: schedule.alarmId,
      scheduledTime: schedule.scheduledTime,
    );
    if (!success) {
      await _scheduleBox.delete(schedule.id);
      throw Exception('Failed to schedule alarm');
    }
  }

  List<ScheduleModel> getActiveSchedules() {
    final activeSchedules = _scheduleBox.values
        .where((s) => s.isActive)
        .toList()
      ..sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));

    log(
      jsonEncode(activeSchedules.map((s) => s.toJson()).toList()),
      name: 'ActiveSchedules',
    );

    return activeSchedules;
  }

  Future<void> cancelSchedule(String id) async {
    final schedule = _scheduleBox.get(id);
    if (schedule == null) return;
    await AlarmService.cancelAlarm(schedule.alarmId);

    await _scheduleBox.put(
      id,
      ScheduleModel(
        id: schedule.id,
        alarmId: schedule.alarmId,
        appName: schedule.appName,
        packageName: schedule.packageName,
        scheduledTime: schedule.scheduledTime,
        label: schedule.label,
        isActive: false,
        createdAt: schedule.createdAt,
        repeatType: schedule.repeatType,       // ✅ preserve
        selectedDays: schedule.selectedDays,   // ✅ preserve
      ),
    );
  }

  Future<void> deleteSchedule(String id) async {
    final schedule = _scheduleBox.get(id);
    if (schedule == null) return;
    await AlarmService.cancelAlarm(schedule.alarmId);
    await _scheduleBox.delete(id);
  }
}
