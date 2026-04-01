import '../../../../../src_export.dart';

part 'schedule_management_event.dart';
part 'schedule_management_state.dart';

class ScheduleManagementBloc
    extends Bloc<ScheduleManagementEvent, ScheduleManagementState> {
  final ScheduleRepository _repository;

  ScheduleManagementBloc(this._repository)
    : super(ScheduleManagementInitial()) {
    on<LoadActiveSchedules>((event, emit) async {
      emit(ScheduleManagementLoading());
      try {
        final schedules = _repository.getActiveSchedules();
        emit(ScheduleManagementLoaded(schedules));
      } catch (e) {
        emit(
          ScheduleManagementError(
            "Failed to load schedules: $e",
            previousSchedules: [],
          ),
        );
      }
    });
    on<CancelScheduleExecution>((event, emit) async {
      // আগের schedules নাও যাতে action loading দেখাতে পারো
      final current = _currentSchedules;
      emit(ScheduleManagementLoaded(current, isActionLoading: true));

      try {
        await _repository.cancelSchedule(event.scheduleId);
        final updated = _repository.getActiveSchedules();
        emit(ScheduleManagementLoaded(updated));
      } catch (e) {
        emit(
          ScheduleManagementError(
            'Failed to cancel schedule',
            previousSchedules: current,
          ),
        );
      }
    });

    on<DeleteSchedule>((event, emit) async {
      final current = _currentSchedules;
      emit(ScheduleManagementLoaded(current, isActionLoading: true));

      try {
        await _repository.deleteSchedule(event.scheduleId);
        final updated = _repository.getActiveSchedules();
        emit(ScheduleManagementLoaded(updated));
      } catch (e) {
        emit(
          ScheduleManagementError(
            'Failed to delete schedule',
            previousSchedules: current,
          ),
        );
      }
    });
  }
  List<ScheduleModel> get _currentSchedules {
    final s = state;
    if (s is ScheduleManagementLoaded) return s.schedules;
    if (s is ScheduleManagementError) return s.previousSchedules;
    return [];
  }
}
