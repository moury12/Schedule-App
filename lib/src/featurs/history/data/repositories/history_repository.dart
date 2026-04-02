import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'dart:developer';
import '../../../../src_export.dart';

class HistoryRepository {
  Box<HistoryModel> get _box => Hive.box<HistoryModel>(HiveBoxes.history);

  List<HistoryModel> getHistory() {
    log(
      jsonEncode(
        _box.values.toList().reversed.toList().map((s) => s.toJson()).toList(),
      ),
      name: 'history',
    );
    return _box.values.toList().reversed.toList();
  }

  Future<void> clearHistory() async {
    await _box.clear();
  }
}
