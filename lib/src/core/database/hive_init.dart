import 'package:hive_flutter/hive_flutter.dart';
import '../../src_export.dart';

class HiveInit {
  HiveInit._();

  // Bump this number whenever you add/remove fields in ScheduleAdapter
  static const int _schemaVersion = 2;

  static Future<void> initialize() async {
    await Hive.initFlutter();

    // নিজে লেখা adapter register করো
    Hive.registerAdapter(ScheduleAdapter());
    Hive.registerAdapter(HistoryAdapter());

    // ── Schema migration: পুরনো data clear করো ──────────────
    // If the adapter changed (8-field → 10-field), old data must be wiped
    // or the BinaryReader will crash in the background alarmCallback
    final metaBox = await Hive.openBox<int>('meta');
    final savedVersion = metaBox.get('scheduleSchemaVersion', defaultValue: 0)!;
    if (savedVersion < _schemaVersion) {
      // Clear old incompatible schedule records
      final oldBox = await Hive.openBox<dynamic>(HiveBoxes.schedules);
      await oldBox.clear();
      await oldBox.close();
      await metaBox.put('scheduleSchemaVersion', _schemaVersion);
    }
    await metaBox.close();
    // ─────────────────────────────────────────────────────────

    await Hive.openBox<ScheduleModel>(HiveBoxes.schedules);
    await Hive.openBox<HistoryModel>(HiveBoxes.history);
  }
}
