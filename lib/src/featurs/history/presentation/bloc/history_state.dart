part of 'history_bloc.dart';

@immutable
sealed class HistoryState {}

final class HistoryInitial extends HistoryState {}

class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<HistoryModel> schedules;
  HistoryLoaded(this.schedules);
}

class HistoryError extends HistoryState {
  final String message;
  final List<HistoryModel> previousHistory;
  HistoryError(this.message, {this.previousHistory = const []});
}
