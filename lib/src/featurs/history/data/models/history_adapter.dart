import 'package:hive_flutter/hive_flutter.dart';
import '../../../../src_export.dart';

class HistoryAdapter extends TypeAdapter<HistoryModel> {
  @override
  final int typeId = 1; // ScheduleAdapter = 0, এটা = 1

  @override
  void write(BinaryWriter writer, HistoryModel obj) {
    writer.writeString(obj.scheduleId);
    writer.writeString(obj.appName);
    writer.writeString(obj.packageName);
    writer.writeInt(obj.scheduledTime.millisecondsSinceEpoch);
    writer.writeInt(obj.executedAt.millisecondsSinceEpoch);
    writer.writeBool(obj.wasSuccessful);
    writer.writeString(obj.note);
  }

  @override
  HistoryModel read(BinaryReader reader) {
    return HistoryModel(
      scheduleId: reader.readString(),
      appName: reader.readString(),
      packageName: reader.readString(),
      scheduledTime: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      executedAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      wasSuccessful: reader.readBool(),
      note: reader.readString(),
    );
  }
}
