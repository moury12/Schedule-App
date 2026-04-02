import 'package:hive_flutter/hive_flutter.dart';
import '../../src_export.dart';

class HiveInit {
  HiveInit._();

  static Future<void> initialize() async {
    await Hive.initFlutter();

    // নিজে লেখা adapter register করো
    Hive.registerAdapter(ScheduleAdapter());
    Hive.registerAdapter(HistoryAdapter());

    await Hive.openBox<ScheduleModel>(HiveBoxes.schedules);
    await Hive.openBox<HistoryModel>(HiveBoxes.history);
  }
}
