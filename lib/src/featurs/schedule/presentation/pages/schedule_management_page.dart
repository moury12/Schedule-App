import '../../../../src_export.dart';

class ScheduleManagementPage extends StatelessWidget {
  const ScheduleManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ScheduleManagementBloc>()..add(LoadActiveSchedules()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("My Schedules"),
          centerTitle: true,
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

            if (schedules.isEmpty) {
              return _buildEmptyState();
            }
            

              return ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.schedules.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final schedule = state.schedules[index];
                  return ScheduleItemCard(
                    schedule: schedule,
                    onCancel: () {
                      _showCancelDialog(context, schedule.id);
                    },
                    onDelete: () {
                      _showDeleteDialog(context, schedule.id);
                    },
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            context.push(RoutesPath.discoverPath);
          },
          label: const Text("New Schedule"),
          icon: const Icon(Icons.add),
        ),
      ),
    );
  }
Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_today_outlined,
            size: 64,
            color: Colors.grey.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          const CustomText(
            'No active schedules found',
            fontSize: 18,
            color: Colors.grey,
          ),
          const SizedBox(height: 8),
          const CustomText(
            'Tap the + button to create one',
            fontSize: 14,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
  void _showDeleteDialog(BuildContext context, String scheduleId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("Delete Schedule"),
        content: const Text("Are you sure you want to permanently delete this schedule?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              context.read<ScheduleManagementBloc>().add(
                DeleteSchedule(scheduleId),
              );
              Navigator.pop(dialogContext);
              AppSnackBar.showSuccess(context, "Schedule deleted successfully");
            },
            child: const Text("Delete permanently", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(BuildContext context, String scheduleId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("Cancel Schedule"),
        content: const Text("Are you sure you want to cancel this schedule?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text("No"),
          ),
          TextButton(
            onPressed: () {
              context.read<ScheduleManagementBloc>().add(
                CancelScheduleExecution(scheduleId),
              );
              Navigator.pop(dialogContext);
              AppSnackBar.showSuccess(context, "Schedule cancelled successfully");
            },
            child: const Text("Yes, Cancel", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
