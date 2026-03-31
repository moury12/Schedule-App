import '../../src_export.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',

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
    ],
  );
}
