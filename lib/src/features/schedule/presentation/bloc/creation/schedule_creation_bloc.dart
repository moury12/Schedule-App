import '../../../../../src_export.dart';

part 'schedule_creation_event.dart';
part 'schedule_creation_state.dart';

class ScheduleCreationBloc
    extends Bloc<ScheduleCreationEvent, ScheduleCreationState> {
  final ScheduleRepository _repository;
  ScheduleCreationBloc(this._repository) : super(ScheduleCreationInitial()) {
    on<ScheduleDateChanged>((event, emit) {
      final current = _currentInitial;
      if (current == null) return;
      _emitUpdated(emit, current.copyWith(date: event.date));
    });

    on<ScheduleTimeChanged>((event, emit) {
      final current = _currentInitial;
      if (current == null) return;
      _emitUpdated(emit, current.copyWith(time: event.time));
    });

    on<ScheduleNoteChanged>((event, emit) {
      final current = _currentInitial;
      if (current == null) return;
      _emitUpdated(emit, current.copyWith(note: event.note));
    });

    on<SaveSchedule>((event, emit) async {
      final current = _currentInitial;
      if (current == null) return;

      final scheduledTime = current.combinedDateTime;
      if (scheduledTime == null) {
        emit(ScheduleCreationError('Please select date and time', current));
        return;
      }
      if (scheduledTime.isBefore(DateTime.now())) {
        emit(ScheduleCreationError('Please select a future time', current));
        return;
      }
      if (_repository.hasConflict(scheduledTime, excludeId: current.editingId)) {
        emit(
          ScheduleCreationError(
            'Conflict: Another schedule exists at this time',
            current,
          ),
        );
        return;
      }
      // ✅ Validate custom days BEFORE emitting ScheduleCreating
      if (current.repeatType == RepeatType.custom &&
          current.selectedDays.isEmpty) {
        emit(
          ScheduleCreationError('Please select at least one day', current),
        );
        return;
      }

      emit(ScheduleCreating());
      try {
        final schedule = current.editingId != null
            ? ScheduleModel(
          id: current.editingId!,
          alarmId: current.editingAlarmId!,
          appName: event.app.name,
          packageName: event.app.packageName,
          scheduledTime: scheduledTime,
          label: current.note,
          isActive: true,
          createdAt: DateTime.now(),
          repeatType: current.repeatType,
          selectedDays: current.selectedDays,
        )
            : ScheduleModel.create(
          appName: event.app.name,
          packageName: event.app.packageName,
          scheduledTime: scheduledTime,
          label: current.note,
          repeatType: current.repeatType,
          selectedDays: current.selectedDays,
        );

        await _repository.saveSchedule(schedule);

        emit(ScheduleCreated());
      } catch (e) {
        emit(
          ScheduleCreationError('Failed to save schedule. Try again.', current),
        );
      }
    });
    on<ScheduleRepeatTypeChanged>((event, emit) {
      final current = _currentInitial;
      if (current == null) return;
      // custom না হলে selectedDays clear করো
      _emitUpdated(
        emit,
        current.copyWith(
          repeatType: event.repeatType,
          selectedDays: event.repeatType == RepeatType.custom
              ? current.selectedDays
              : [],
        ),
      );
    });

    on<ScheduleSelectedDaysChanged>((event, emit) {
      final current = _currentInitial;
      if (current == null) return;
      _emitUpdated(emit, current.copyWith(selectedDays: event.selectedDays));
    });

    on<InitializeScheduleEdit>((event, emit) {
      final schedule = event.schedule;
      emit(
        ScheduleCreationInitial(
          date: schedule.scheduledTime,
          time: TimeOfDay.fromDateTime(schedule.scheduledTime),
          note: schedule.label,
          repeatType: schedule.repeatType,
          selectedDays: schedule.selectedDays,
          editingId: schedule.id,
          editingAlarmId: schedule.alarmId,
        ),
      );
    });
  }

  void _emitUpdated(
    Emitter<ScheduleCreationState> emit,
    ScheduleCreationInitial updated,
  ) {
    if (state is ScheduleCreationError) {
      emit((state as ScheduleCreationError).withUpdatedState(updated));
    } else {
      emit(updated);
    }
  }

  ScheduleCreationInitial? get _currentInitial {
    final s = state; //বিল্ট-ইন প্রপার্টি
    if (s is ScheduleCreationInitial) return s;
    if (s is ScheduleCreationError) return s.previousState;
    return null;
  }
}
