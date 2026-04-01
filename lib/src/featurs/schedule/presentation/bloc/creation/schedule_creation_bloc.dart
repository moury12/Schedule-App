import 'dart:convert';
import 'dart:developer';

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
      if (_repository.hasConflict(scheduledTime)) {
        emit(
          ScheduleCreationError(
            'Conflict: Another schedule exists at this time',
            current,
          ),
        );
        return;
      }
      emit(ScheduleCreating());
      try {
        final schedule = ScheduleModel.create(
          appName: event.app.name,
          packageName: event.app.packageName,
          scheduledTime: scheduledTime,
          label: current.note,
        );

        await _repository.saveSchedule(schedule);
        log(
          jsonEncode(
            _repository.getActiveSchedules().map((s) => s.toJson()).toList(),
          ),
        );
        emit(ScheduleCreated());
      } catch (e) {
        emit(
          ScheduleCreationError('Failed to save schedule. Try again.', current),
        );
      }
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
