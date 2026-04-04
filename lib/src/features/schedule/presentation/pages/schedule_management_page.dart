import '../../../../src_export.dart';

class ScheduleManagementPage extends StatefulWidget {
  const ScheduleManagementPage({super.key});

  @override
  State<ScheduleManagementPage> createState() => _ScheduleManagementPageState();
}

class _ScheduleManagementPageState extends State<ScheduleManagementPage> {
  bool _hasOverlayPermission = true;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
    context.read<ScheduleManagementBloc>().add(LoadActiveSchedules());
  }

  Future<void> _checkPermissions() async {
    final granted = await PermissionService.hasOverlayPermission();
    if (mounted) {
      setState(() {
        _hasOverlayPermission = granted;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Schedules"),
        actions: [
          IconButton(
            onPressed: () => context.push(RoutesPath.historyPath),
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: BlocConsumer<ScheduleManagementBloc, ScheduleManagementState>(
        listener: (context, state) {
          if (state is ScheduleManagementError) {
            AppSnackBar.showError(context, state.message);
          }
        },
        builder: (context, state) {
          if (state is ScheduleManagementLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          final schedules = switch (state) {
            ScheduleManagementLoaded() => state.schedules,
            ScheduleManagementError() => state.previousSchedules,
            _ => <ScheduleModel>[],
          };
          final isActionLoading = state is ScheduleManagementLoaded
              ? state.isActionLoading
              : false;

          return Column(
            children: [
              if (!_hasOverlayPermission)
                Container(
                  width: double.infinity,
                  color: Colors.orange.withOpacity(0.1),
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Permission Required!",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Display over other apps permission is needed to launch apps from the background.",
                        style: TextStyle(fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () async {
                          await PermissionService.checkAndRequestPermissions();
                          _checkPermissions();
                        },
                        child: const Text("Grant Permission"),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: Stack(
                  children: [
                    RefreshIndicator(
                      onRefresh: () => refreshScheduleList(context),
                      child: CustomScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        slivers: [
                          if (schedules.isEmpty)
                            SliverFillRemaining(
                              hasScrollBody: false,
                              child: buildEmptyState(),
                            )
                          else
                            SliverPadding(
                              padding: AppPadding.getPadding12H(context),
                              sliver: SliverList.separated(
                                itemCount: schedules.length,
                                itemBuilder: (context, index) {
                                  final schedule = schedules[index];
                                  return ScheduleItemCard(
                                    schedule: schedule,
                                    onEdit: () async {
                                      final app = await InstalledApps.getAppInfo(
                                        schedule.packageName,
                                      );
                                      if (context.mounted) {
                                        context.push(
                                          RoutesPath.scheduleCreationPath,
                                          extra: {
                                            'app': app,
                                            'schedule': schedule,
                                          },
                                        );
                                      }
                                    },
                                    onDelete: () =>
                                        showDeleteDialog(context, schedule.id),
                                  );
                                },
                                separatorBuilder: (context, index) =>
                                    const SizedBox(height: 7),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (isActionLoading)
                      const Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: LinearProgressIndicator(),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          context.push(RoutesPath.discoverPath);
        },
        child: Container(
          padding: AppPadding.getPadding10(context),
          margin: AppPadding.getPadding10(context),
          decoration: BoxDecoration(
            color: AppColors.kSecondaryColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [Icon(Icons.add), Text("New Schedule")],
          ),
        ),
      ),
    );
  }
}
