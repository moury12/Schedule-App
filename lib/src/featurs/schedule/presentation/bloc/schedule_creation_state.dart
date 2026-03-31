part of 'schedule_creation_bloc.dart';

sealed class ScheduleCreationState {}

final class ScheduleCreationInitial extends ScheduleCreationState {
  final DateTime? date;
  final TimeOfDay? time;
  final String note;

  ScheduleCreationInitial({
    this.date,
    this.time,
    this.note = '',
  });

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
}

final class ScheduleCreating extends ScheduleCreationState {}

final class ScheduleCreated extends ScheduleCreationState {}

final class ScheduleCreationError extends ScheduleCreationState {
  final String message;
  ScheduleCreationError(this.message);
}
