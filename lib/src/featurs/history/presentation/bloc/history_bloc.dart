import 'package:schedule_app/src/src_export.dart';

part 'history_event.dart';
part 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final HistoryRepository historyRepository;
  HistoryBloc(this.historyRepository) : super(HistoryInitial()) {
    on<LoadHistory>((event, emit) async {
      emit(HistoryLoading());
      try {
        final result = historyRepository.getHistory();
        emit(HistoryLoaded(result));
      } catch (e) {
        emit(HistoryError(e.toString()));
      }
    });
    on<ClearHistory>((event, emit) async {
      final current = state is HistoryLoaded
          ? (state as HistoryLoaded).schedules
          : <HistoryModel>[];

      emit(HistoryLoaded([]));
      try {
        await historyRepository.clearHistory();
        final updated = historyRepository.getHistory();
        emit(HistoryLoaded(updated));
      } catch (e) {
        emit(HistoryLoaded(current));
        emit(HistoryError(e.toString(), previousHistory: current));
      }
    });
  }
}
