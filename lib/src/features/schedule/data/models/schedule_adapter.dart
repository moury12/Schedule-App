import 'package:hive_flutter/hive_flutter.dart';
import '../../../../src_export.dart';

class ScheduleAdapter extends TypeAdapter<ScheduleModel> {
  @override
  final int typeId = 0; // unique id, পরে change করবে না

  // Object → Hive (save করার সময়)
  @override
  void write(BinaryWriter writer, ScheduleModel obj) {
    writer.writeString(obj.id);
    writer.writeInt(obj.alarmId);
    writer.writeString(obj.appName);
    writer.writeString(obj.packageName);
    writer.writeInt(obj.scheduledTime.millisecondsSinceEpoch);
    writer.writeString(obj.label);
    writer.writeBool(obj.isActive);
    writer.writeInt(obj.createdAt.millisecondsSinceEpoch);
  }

  // Hive → Object (read করার সময়)
  @override
  ScheduleModel read(BinaryReader reader) {
    return ScheduleModel(
      id: reader.readString(),
      alarmId: reader.readInt(),
      appName: reader.readString(),
      packageName: reader.readString(),
      scheduledTime: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      label: reader.readString(),
      isActive: reader.readBool(),
      createdAt: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
    );
  }
}
