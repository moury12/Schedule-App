import '../../src_export.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (context) =>
                sl<ScheduleManagementBloc>()..add(LoadActiveSchedules()),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: RoutesPath.scheduleManagementPath,
            builder: (context, state) => const ScheduleManagementPage(),
          ),
          GoRoute(
            path: RoutesPath.discoverPath,
            builder: (context, state) => const DiscoverPage(),
          ),
          GoRoute(
            path: RoutesPath.scheduleCreationPath,
            builder: (context, state) {
              final AppInfo app = state.extra as AppInfo;
              return ScheduleCreationPage(app: app);
            },
          ),
        ],
      ),
      GoRoute(
        path: RoutesPath.historyPath,
        builder: (context, state) => const HistoryPage(),
      ),
    ],
  );
}
