import '../../../../src_export.dart';

class DiscoverAppList extends StatelessWidget {
  const DiscoverAppList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DiscoverInstalledAppBloc, DiscoverInstalledAppState>(
      builder: (context, state) {
        if (state is DiscoverInstalledAppLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is DiscoverInstalledAppError) {
          return Center(child: Text("Error: ${state.message}"));
        }

        if (state is DiscoverInstalledAppLoaded) {
          if (state.filteredApps.isEmpty) {
            return const Center(child: Text("No apps found."));
          }

          return ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 8),
            itemCount: state.filteredApps.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final app = state.filteredApps[index];
              return AppItemWidget(app: app);
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
