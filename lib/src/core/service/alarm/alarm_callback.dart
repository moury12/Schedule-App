import 'dart:developer';

import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:installed_apps/installed_apps.dart';

import '../../../src_export.dart';

@pragma('vm:entry-point')
void alarmCallback(int alarmId) async {
  try {
    await Hive.initFlutter();

    // ✅ আগে check করো, registered না থাকলেই register করো
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ScheduleAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(HistoryAdapter());
    }

    final box = await Hive.openBox<ScheduleModel>(HiveBoxes.schedules);

    final schedule = box.values.cast<ScheduleModel?>().firstWhere(
      (s) => s?.alarmId == alarmId,
      orElse: () => null,
    );

    if (schedule == null) {
      log('⚠️ Schedule not found for alarmId: $alarmId', name: 'AlarmCallback');
      return;
    }

    // ✅ সরাসরি launch — কোনো delay নেই
    final launched = await InstalledApps.startApp(schedule.packageName);
    log('🚀 Launch: $launched for ${schedule.appName}', name: 'AlarmCallback');

    // ✅ History save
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

    // ✅ Repeat হলে next alarm set করো
    if (schedule.repeatType != RepeatType.once) {
      final nextTime = schedule.nextOccurrence();
      log('⏭️ Next: $nextTime', name: 'AlarmCallback');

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
        log('⏰ Rescheduled: $newAlarmId for $nextTime', name: 'AlarmCallback');
      }
    }
  } catch (e, st) {
    log('❌ ERROR: $e\n$st', name: 'AlarmCallback');
  }
}
