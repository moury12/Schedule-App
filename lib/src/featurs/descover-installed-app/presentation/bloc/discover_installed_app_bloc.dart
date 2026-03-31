import 'package:bloc/bloc.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:installed_apps/app_info.dart';

part 'discover_installed_app_event.dart';
part 'discover_installed_app_state.dart';

class DiscoverInstalledAppBloc extends Bloc<DiscoverInstalledAppEvent, DiscoverInstalledAppState> {
  DiscoverInstalledAppBloc() : super(DiscoverInstalledAppInitial()) {
    on<LoadInstalledApps>((event, emit) async {
      emit(DiscoverInstalledAppLoading());
      try {
        final apps = await InstalledApps.getInstalledApps(
          excludeSystemApps: true,
          withIcon: true,
        );
        emit(DiscoverInstalledAppLoaded(
          allApps: apps,
          filteredApps: apps,
        ));
      } catch (e) {
        emit(DiscoverInstalledAppError(e.toString()));
      }
    });

    on<SearchInstalledApps>((event, emit) {
      if (state is DiscoverInstalledAppLoaded) {
        final currentState = state as DiscoverInstalledAppLoaded;
        final query = event.query.toLowerCase();

        if (query.isEmpty) {
          emit(DiscoverInstalledAppLoaded(
            allApps: currentState.allApps,
            filteredApps: currentState.allApps,
            query: '',
          ));
          return;
        }

        final filteredApps = currentState.allApps.where((app) {
          final name = app.name.toLowerCase();
          final packageName = app.packageName.toLowerCase();
          return name.contains(query) || packageName.contains(query);
        }).toList();


        emit(DiscoverInstalledAppLoaded(
          allApps: currentState.allApps,
          filteredApps: filteredApps,
          query: event.query,
        ));
      }
    });
  }
}

