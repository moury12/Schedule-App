import '../../src_export.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: RoutesPath.scheduleManagementPath,
        builder: (BuildContext context, GoRouterState state) {
          return const ScheduleManagementPage();
        },
      ),
      GoRoute(
        path: RoutesPath.discoverPath,
        builder: (BuildContext context, GoRouterState state) {
          return const DiscoverPage();
        },
      ),
      GoRoute(
        path: RoutesPath.scheduleCreationPath,
        builder: (BuildContext context, GoRouterState state) {
          final AppInfo app = state.extra as AppInfo;
          return ScheduleCreationPage(app: app);
        },
      ),
      GoRoute(
        path: RoutesPath.historyPath,
        builder: (BuildContext context, GoRouterState state) {
          return const HistoryPage();
        },
      ),
    ],
  );
}
