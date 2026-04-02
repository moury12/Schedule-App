import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import '../../../src_export.dart';

class AlarmService {
  AlarmService._();

  // ── Schedule set করো ──────────────────────────────
  static Future<bool> scheduleAlarm({
    required int alarmId,
    required DateTime scheduledTime,
  }) async {
    return await AndroidAlarmManager.oneShotAt(
      scheduledTime,
      alarmId,
      alarmCallback,
      exact: true, // exact time এ fire হবে
      wakeup: true, // phone sleep এ থাকলেও wake করবে
      rescheduleOnReboot: true, // phone restart হলেও আবার schedule হবে
      allowWhileIdle: true, // Doze mode এও কাজ করবে
    );
  }

  // ── Alarm cancel করো ──────────────────────────────
  static Future<bool> cancelAlarm(int alarmId) async {
    return await AndroidAlarmManager.cancel(alarmId);
  }
}
