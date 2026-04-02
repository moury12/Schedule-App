import 'package:get_it/get_it.dart';
import '../../src_export.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Discover Installed App
  // Bloc
  sl.registerFactory(() => DiscoverInstalledAppBloc());

  //! Features - Schedule Creation
  // Repository
  sl.registerLazySingleton<ScheduleRepository>(() => ScheduleRepository());
  sl.registerLazySingleton<HistoryRepository>(() => HistoryRepository());
  // Bloc
  sl.registerFactory(() => ScheduleCreationBloc(sl<ScheduleRepository>()));
  sl.registerFactory(() => ScheduleManagementBloc(sl<ScheduleRepository>()));
  sl.registerFactory(() => HistoryBloc(sl<HistoryRepository>()));
}
