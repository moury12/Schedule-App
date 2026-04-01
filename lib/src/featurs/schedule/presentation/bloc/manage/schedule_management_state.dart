part of 'schedule_management_bloc.dart';

abstract class ScheduleManagementState {}

class ScheduleManagementInitial extends ScheduleManagementState {}

class ScheduleManagementLoading extends ScheduleManagementState {}

class ScheduleManagementLoaded extends ScheduleManagementState {
  final List<ScheduleModel> schedules;
  final bool isActionLoading;
  ScheduleManagementLoaded(this.schedules, {this.isActionLoading = false});
}

final class ScheduleManagementError extends ScheduleManagementState {
  final String message;
  final List<ScheduleModel> previousSchedules;
  ScheduleManagementError(this.message, {this.previousSchedules = const []});
}
