import 'package:get_it/get_it.dart';
import '../../src_export.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Discover Installed App
  // Bloc
  sl.registerFactory(() => DiscoverInstalledAppBloc());

  //! Features - Schedule Creation
  // Bloc
  sl.registerFactory(() => ScheduleCreationBloc());
}


