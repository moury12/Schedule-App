part of 'schedule_management_bloc.dart';

abstract class ScheduleManagementEvent {}

class LoadActiveSchedules extends ScheduleManagementEvent {}

class CancelScheduleExecution extends ScheduleManagementEvent {
  final String scheduleId;
  CancelScheduleExecution(this.scheduleId);
}

class DeleteSchedule extends ScheduleManagementEvent {
  final String scheduleId;
  DeleteSchedule(this.scheduleId);
}
