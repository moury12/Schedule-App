part of 'history_bloc.dart';

@immutable
sealed class HistoryEvent {}

class LoadHistory extends HistoryEvent {}

class ClearHistory extends HistoryEvent {}
