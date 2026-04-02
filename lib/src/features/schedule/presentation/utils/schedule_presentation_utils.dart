import '../../../../src_export.dart';

/// Refreshes the active schedules and waits until the load completes or fails.
Future<void> refreshScheduleList(BuildContext context) async {
  await refreshBloc<ScheduleManagementBloc, ScheduleManagementState>(
    context,
    event: LoadActiveSchedules(),
    isCompletionState: (state) =>
        state is ScheduleManagementLoaded || state is ScheduleManagementError,
  );
}
