import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class PermissionService {
  PermissionService._();

  static Future<void> checkAndRequestPermissions() async {
    if (!Platform.isAndroid) return;

    // 1. Exact Alarm Permission (Android 12+)
    // Although we have USE_EXACT_ALARM, for older versions we might still want to check
    if (await Permission.scheduleExactAlarm.isDenied) {
      await Permission.scheduleExactAlarm.request();
    }

    // 2. Overlay Permission (Needed to start activities from background on Android 10+)
    if (await Permission.systemAlertWindow.isDenied) {
      await Permission.systemAlertWindow.request();
    }

    // 3. Battery Optimizations
    if (await Permission.ignoreBatteryOptimizations.isDenied) {
      await Permission.ignoreBatteryOptimizations.request();
    }
  }

  static Future<bool> hasOverlayPermission() async {
    if (!Platform.isAndroid) return true;
    return await Permission.systemAlertWindow.isGranted;
  }
  
  static Future<bool> hasExactAlarmPermission() async {
    if (!Platform.isAndroid) return true;
    return await Permission.scheduleExactAlarm.isGranted;
  }
}
