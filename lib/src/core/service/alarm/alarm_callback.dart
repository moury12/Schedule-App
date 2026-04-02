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
    historyBox.add(HistoryModel.success(
      scheduleId: schedule.id,
      appName: schedule.appName,
      packageName: schedule.packageName,
      scheduledTime: schedule.scheduledTime,
    ));
  } else {
    historyBox.add(HistoryModel.failure(
      scheduleId: schedule.id,
      appName: schedule.appName,
      packageName: schedule.packageName,
      scheduledTime: schedule.scheduledTime,
      errorMessage: 'Failed to launch app',
    ));
  }
}
