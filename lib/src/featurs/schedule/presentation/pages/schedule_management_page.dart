import '../../../../src_export.dart';

class ScheduleManagementPage extends StatelessWidget {
  const ScheduleManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<ScheduleManagementBloc>()..add(LoadActiveSchedules()),
      child: Scaffold(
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

            return Stack(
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
                                onCancel: () =>
                                    showCancelDialog(context, schedule.id),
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
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [const Icon(Icons.add), const Text("New Schedule")],
            ),
          ),
        ),
      ),
    );
  }
}
