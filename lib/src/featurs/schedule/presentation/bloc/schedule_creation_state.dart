part of 'schedule_creation_bloc.dart';

sealed class ScheduleCreationState {}

final class ScheduleCreationInitial extends ScheduleCreationState {
  final DateTime? date;
  final TimeOfDay? time;
  final String note;

  ScheduleCreationInitial({this.date, this.time, this.note = ''});

  ScheduleCreationInitial copyWith({
    DateTime? date,
    TimeOfDay? time,
    String? note,
  }) {
    return ScheduleCreationInitial(
      date: date ?? this.date,
      time: time ?? this.time,
      note: note ?? this.note,
    );
  }

  DateTime? get combinedDateTime {
    if (date == null || time == null) return null;
    return DateTime(
      date!.year,
      date!.month,
      date!.day,
      time!.hour,
      time!.minute,
    );
  }
}

final class ScheduleCreating extends ScheduleCreationState {}

final class ScheduleCreated extends ScheduleCreationState {}

final class ScheduleCreationError extends ScheduleCreationState {
  final String message;
  final ScheduleCreationInitial previousState;
  ScheduleCreationError(this.message, this.previousState);
  ScheduleCreationError withUpdatedState(ScheduleCreationInitial newState) {
    return ScheduleCreationError(message, newState);
  }
}
