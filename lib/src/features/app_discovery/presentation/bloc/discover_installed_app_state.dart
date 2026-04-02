part of 'discover_installed_app_bloc.dart';

sealed class DiscoverInstalledAppState {}

final class DiscoverInstalledAppInitial extends DiscoverInstalledAppState {}

final class DiscoverInstalledAppLoading extends DiscoverInstalledAppState {}

final class DiscoverInstalledAppLoaded extends DiscoverInstalledAppState {
  final List<AppInfo> allApps;
  final List<AppInfo> filteredApps;
  final String query;

  DiscoverInstalledAppLoaded({
    required this.allApps,
    required this.filteredApps,
    this.query = '',
  });
}

final class DiscoverInstalledAppError extends DiscoverInstalledAppState {
  final String message;
  DiscoverInstalledAppError(this.message);
}
