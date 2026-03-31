import '../../../../src_export.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<DiscoverInstalledAppBloc>()..add(LoadInstalledApps()),

      child: Scaffold(
        appBar: AppBar(title: const Text("Select App")),
        body: Padding(
          padding: AppPadding.getPadding12H(context),
          child: Column(
            children: [
              Builder(
                builder: (context) {
                  return CustomTextField(
                    hintText: "Search apps",
                    onChanged: (query) {
                      context.read<DiscoverInstalledAppBloc>().add(
                        SearchInstalledApps(query),
                      );
                    },
                  );
                },
              ),
              space16H,
              const Expanded(child: DiscoverAppList()),
            ],
          ),
        ),
      ),
    );
  }
}
