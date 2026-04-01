import '../../../../src_export.dart';

part 'schedule_management_event.dart';
part 'schedule_management_state.dart';

class ScheduleManagementBloc
    extends Bloc<ScheduleManagementEvent, ScheduleManagementState> {
  final ScheduleRepository _repository;

  ScheduleManagementBloc(this._repository) : super(ScheduleManagementInitial()) {
    on<LoadActiveSchedules>((event, emit) async {
      emit(ScheduleManagementLoading());
      try {
        final schedules = _repository.getActiveSchedules();
        emit(ScheduleManagementLoaded(schedules));
      } catch (e) {
        emit(ScheduleManagementError("Failed to load schedules: $e"));
      }
    });

    on<CancelScheduleExecution>((event, emit) async {
      try {
        await _repository.cancelSchedule(event.scheduleId);
        // Refresh the list after cancellation
        final schedules = _repository.getActiveSchedules();
        emit(ScheduleManagementLoaded(schedules));
      } catch (e) {
        emit(ScheduleManagementError("Failed to cancel schedule: $e"));
      }
    });

    on<DeleteSchedule>((event, emit) async {
      try {
        await _repository.deleteSchedule(event.scheduleId);
        // Refresh the list after deletion
        final schedules = _repository.getActiveSchedules();
        emit(ScheduleManagementLoaded(schedules));
      } catch (e) {
        emit(ScheduleManagementError("Failed to delete schedule: $e"));
      }
    });
  }
}
