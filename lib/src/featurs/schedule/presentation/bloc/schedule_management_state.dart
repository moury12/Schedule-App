part of 'schedule_management_bloc.dart';

abstract class ScheduleManagementState {}

class ScheduleManagementInitial extends ScheduleManagementState {}

class ScheduleManagementLoading extends ScheduleManagementState {}

class ScheduleManagementLoaded extends ScheduleManagementState {
  final List<ScheduleModel> schedules;
  ScheduleManagementLoaded(this.schedules);
}

class ScheduleManagementError extends ScheduleManagementState {
  final String message;
  ScheduleManagementError(this.message);
}
