part of 'schedule_creation_bloc.dart';

sealed class ScheduleCreationState {}

final class ScheduleCreationInitial extends ScheduleCreationState {
  final DateTime? date;
  final TimeOfDay? time;
  final String note;
  final RepeatType repeatType;
  final List<int> selectedDays;
  ScheduleCreationInitial({
    this.date,
    this.time,
    this.note = '',
    this.repeatType = RepeatType.once,
    this.selectedDays = const [],
  });

  ScheduleCreationInitial copyWith({
    DateTime? date,
    TimeOfDay? time,
    String? note,
    RepeatType? repeatType,
    List<int>? selectedDays,
  }) {
    return ScheduleCreationInitial(
      date: date ?? this.date,
      time: time ?? this.time,
      note: note ?? this.note,
      repeatType: repeatType ?? this.repeatType,
      selectedDays: selectedDays ?? this.selectedDays,
    );
  }

  DateTime? get combinedDateTime {
    if (time == null) return null;

    if (repeatType == RepeatType.once) {
      if (date == null) return null;
      return DateTime(
        date!.year,
        date!.month,
        date!.day,
        time!.hour,
        time!.minute,
      );
    }

    // Repeat এর ক্ষেত্রে আজকের date দিয়ে একটা DateTime বানাও
    // alarmCallback নিজেই পরেরটা calculate করবে
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, time!.hour, time!.minute);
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
