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
  // schedule_creation_state.dart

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

    // Repeat এর জন্য — প্রথম valid occurrence বের করো
    return _firstOccurrence();
  }

  DateTime? _firstOccurrence() {
    if (time == null) return null;

    final now = DateTime.now();

    // effective days বের করো
    final days = switch (repeatType) {
      RepeatType.daily => [1, 2, 3, 4, 5, 6, 7],
      RepeatType.weekdays => [1, 2, 3, 4, 5],
      RepeatType.weekends => [6, 7],
      RepeatType.custom => selectedDays,
      RepeatType.once => <int>[],
    };

    if (days.isEmpty) return null;

    // আজকে থেকে শুরু করো — i=0 মানে আজকেই check করো
    for (int i = 0; i <= 7; i++) {
      final candidate = now.add(Duration(days: i));
      final candidateAt = DateTime(
        candidate.year,
        candidate.month,
        candidate.day,
        time!.hour,
        time!.minute,
      );

      // আজকের দিন valid এবং time এখনো পার হয়নি
      if (days.contains(candidate.weekday) && candidateAt.isAfter(now)) {
        return candidateAt;
      }
    }

    return null;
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
