import '../../../../src_export.dart';

part 'schedule_creation_event.dart';
part 'schedule_creation_state.dart';

class ScheduleCreationBloc
    extends Bloc<ScheduleCreationEvent, ScheduleCreationState> {
  ScheduleCreationBloc() : super(ScheduleCreationInitial()) {
    on<ScheduleDateChanged>((event, emit) {
      if (state is ScheduleCreationInitial) {
        emit((state as ScheduleCreationInitial).copyWith(date: event.date));
      }
    });

    on<ScheduleTimeChanged>((event, emit) {
      if (state is ScheduleCreationInitial) {
        emit((state as ScheduleCreationInitial).copyWith(time: event.time));
      }
    });

    on<ScheduleNoteChanged>((event, emit) {
      if (state is ScheduleCreationInitial) {
        emit((state as ScheduleCreationInitial).copyWith(note: event.note));
      }
    });

    on<SaveSchedule>((event, emit) async {
      final currentState = state;
      if (currentState is ScheduleCreationInitial) {
        if (currentState.date == null || currentState.time == null) {
          emit(ScheduleCreationError("Please select date and time"));
          emit(currentState); // Return to initial state with data
          return;
        }

        emit(ScheduleCreating());
        // Simulating saved schedule
        await Future.delayed(const Duration(seconds: 1));

        emit(ScheduleCreated());
      }
    });
  }
}
