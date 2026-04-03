import '../../../../src_export.dart';

Future<void> refreshScheduleList(BuildContext context) async {
  await refreshBloc<ScheduleManagementBloc, ScheduleManagementState>(
    context,
    event: LoadActiveSchedules(),
    isCompletionState: (state) =>
        state is ScheduleManagementLoaded || state is ScheduleManagementError,
  );
}
