import '../../../../src_export.dart';

void showDeleteDialog(BuildContext context, String scheduleId) {
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text("Delete Schedule"),
      content: const Text(
        "Are you sure you want to permanently delete this schedule?",
      ),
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
          child: const Text(
            "Delete permanently",
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    ),
  );
}

void showCancelDialog(BuildContext context, String scheduleId) {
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
