import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';

import 'src/src_export.dart';
import 'src/core/di/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await HiveInit.initialize();
  await AndroidAlarmManager.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Schedule App',
      theme: AppTheme.getLightTheme(context),
      routerConfig: AppRouter.router,
    );
  }
}
