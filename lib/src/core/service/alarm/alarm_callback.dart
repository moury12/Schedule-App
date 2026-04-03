import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:installed_apps/installed_apps.dart';

import '../../../src_export.dart';

@pragma('vm:entry-point')
void alarmCallback(int alarmId) async {
  // Background isolate এ Hive আলাদাভাবে init করতে হবে
  await Hive.initFlutter();
  Hive.registerAdapter(ScheduleAdapter());
  Hive.registerAdapter(HistoryAdapter());

  final box = await Hive.openBox<ScheduleModel>(HiveBoxes.schedules);

  // alarmId দিয়ে schedule খুঁজে বের করো
  final schedule = box.values.firstWhere(
    (s) => s.alarmId == alarmId,
    orElse: () => throw Exception('Schedule not found'),
  );

  // App launch করো
  final launched = await InstalledApps.startApp(schedule.packageName);

  // History save করো
  final historyBox = await Hive.openBox<HistoryModel>(HiveBoxes.history);
  if (launched ?? false) {
    historyBox.add(
      HistoryModel.success(
        scheduleId: schedule.id,
        appName: schedule.appName,
        packageName: schedule.packageName,
        scheduledTime: schedule.scheduledTime,
      ),
    );
  } else {
    historyBox.add(
      HistoryModel.failure(
        scheduleId: schedule.id,
        appName: schedule.appName,
        packageName: schedule.packageName,
        scheduledTime: schedule.scheduledTime,
        errorMessage: 'Failed to launch app',
      ),
    );
  }
  if (schedule.repeatType != RepeatType.once) {
    final nextTime = schedule.nextOccurrence();
    if (nextTime != null) {
      final newAlarmId = DateTime.now().millisecondsSinceEpoch % 100000;
      final updatedSchedule = ScheduleModel(
        id: schedule.id,
        alarmId: newAlarmId,
        appName: schedule.appName,
        packageName: schedule.packageName,
        scheduledTime: nextTime,
        label: schedule.label,
        isActive: true,
        createdAt: schedule.createdAt,
        repeatType: schedule.repeatType,
        selectedDays: schedule.selectedDays,
      );
      await box.put(schedule.id, updatedSchedule);
      await AndroidAlarmManager.oneShotAt(
        nextTime,
        newAlarmId,
        alarmCallback,
        exact: true,
        wakeup: true,
        rescheduleOnReboot: true,
        allowWhileIdle: true,
      );
    }
  }
}
