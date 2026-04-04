part of 'schedule_creation_bloc.dart';

sealed class ScheduleCreationEvent {}

class ScheduleDateChanged extends ScheduleCreationEvent {
  final DateTime date;
  ScheduleDateChanged(this.date);
}

class ScheduleTimeChanged extends ScheduleCreationEvent {
  final TimeOfDay time;
  ScheduleTimeChanged(this.time);
}

class ScheduleNoteChanged extends ScheduleCreationEvent {
  final String note;
  ScheduleNoteChanged(this.note);
}

class SaveSchedule extends ScheduleCreationEvent {
  final AppInfo app;
  SaveSchedule(this.app);
}

class ScheduleRepeatTypeChanged extends ScheduleCreationEvent {
  final RepeatType repeatType;
  ScheduleRepeatTypeChanged(this.repeatType);
}

class ScheduleSelectedDaysChanged extends ScheduleCreationEvent {
  final List<int> selectedDays;
  ScheduleSelectedDaysChanged(this.selectedDays);
}

class InitializeScheduleEdit extends ScheduleCreationEvent {
  final ScheduleModel schedule;
  InitializeScheduleEdit(this.schedule);
}
