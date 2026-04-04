part of 'schedule_creation_bloc.dart';

sealed class ScheduleCreationState {}

final class ScheduleCreationInitial extends ScheduleCreationState {
  final DateTime? date;
  final TimeOfDay? time;
  final String note;
  final RepeatType repeatType;
  final List<int> selectedDays;
  final String? editingId;
  final int? editingAlarmId;
  ScheduleCreationInitial({
    this.date,
    this.time,
    this.note = '',
    this.repeatType = RepeatType.once,
    this.selectedDays = const [],
    this.editingId,
    this.editingAlarmId,
  });

  ScheduleCreationInitial copyWith({
    DateTime? date,
    TimeOfDay? time,
    String? note,
    RepeatType? repeatType,
    List<int>? selectedDays,
    String? editingId,
    int? editingAlarmId,
  }) {
    return ScheduleCreationInitial(
      date: date ?? this.date,
      time: time ?? this.time,
      note: note ?? this.note,
      repeatType: repeatType ?? this.repeatType,
      selectedDays: selectedDays ?? this.selectedDays,
      editingId: editingId ?? this.editingId,
      editingAlarmId: editingAlarmId ?? this.editingAlarmId,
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

    final days = switch (repeatType) {
      RepeatType.daily => [1, 2, 3, 4, 5, 6, 7],
      RepeatType.weekdays => [1, 2, 3, 4, 5],
      RepeatType.weekends => [6, 7],
      RepeatType.custom => selectedDays,
      RepeatType.once => <int>[],
    };

    if (days.isEmpty) return null;

    for (int i = 0; i <= 7; i++) {
      final candidate = now.add(Duration(days: i));
      final candidateAt = DateTime(
        candidate.year,
        candidate.month,
        candidate.day,
        time!.hour,
        time!.minute,
      );

      if (days.contains(candidate.weekday)) {
        // যদি সময়টি ভবিষ্যতের হয়
        if (candidateAt.isAfter(now)) {
          return candidateAt;
        }

        // যদি আজকেরই সময় হয় এবং মিনিট একই থাকে, কিন্তু কয়েক সেকেন্ড পার হয়ে গেছে
        if (i == 0 &&
            candidateAt.year == now.year &&
            candidateAt.month == now.month &&
            candidateAt.day == now.day &&
            candidateAt.hour == now.hour &&
            candidateAt.minute == now.minute) {
          return now.add(const Duration(seconds: 5)); // ৫ সেকেন্ড পরে ফায়ার হবে
        }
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
