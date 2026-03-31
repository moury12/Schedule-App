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
}
