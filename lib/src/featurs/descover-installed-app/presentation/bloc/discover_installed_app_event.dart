part of 'discover_installed_app_bloc.dart';

sealed class DiscoverInstalledAppEvent {}

final class LoadInstalledApps extends DiscoverInstalledAppEvent {}

final class SearchInstalledApps extends DiscoverInstalledAppEvent {
  final String query;
  SearchInstalledApps(this.query);
}

