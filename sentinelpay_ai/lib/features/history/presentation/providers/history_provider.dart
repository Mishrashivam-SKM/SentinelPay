import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../analysis/domain/engine/models/analysis_session.dart';
import '../../../../shared/providers/core_providers.dart';
import '../../../../core/errors/failures.dart';

class HistoryState {
  final List<AnalysisSession> sessions;
  final String? filterRiskLevel;
  final String searchQuery;

  HistoryState({
    this.sessions = const [],
    this.filterRiskLevel,
    this.searchQuery = '',
  });

  HistoryState copyWith({
    List<AnalysisSession>? sessions,
    String? filterRiskLevel,
    String? searchQuery,
  }) {
    return HistoryState(
      sessions: sessions ?? this.sessions,
      filterRiskLevel: filterRiskLevel,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class HistoryNotifier extends AutoDisposeAsyncNotifier<HistoryState> {
  @override
  Future<HistoryState> build() async {
    return _loadSessions(HistoryState());
  }

  Future<HistoryState> _loadSessions(HistoryState currentState) async {
    final repository = await ref.watch(analysisSessionRepositoryProvider.future);
    
    if (currentState.searchQuery.isNotEmpty) {
      final result = await repository.searchSessions(currentState.searchQuery);
      return result.fold(
        (Failure failure) => throw Exception(failure.message),
        (List<AnalysisSession> sessions) {
          var filtered = sessions;
          if (currentState.filterRiskLevel != null && currentState.filterRiskLevel != 'ALL') {
            filtered = sessions.where((s) => s.riskLevel == currentState.filterRiskLevel).toList();
          }
          return currentState.copyWith(sessions: filtered);
        },
      );
    } else {
      final riskFilter = (currentState.filterRiskLevel != null && currentState.filterRiskLevel != 'ALL') ? currentState.filterRiskLevel : null;
      final result = await repository.getAllSessions(limit: 50, riskLevel: riskFilter);
      return result.fold(
        (Failure failure) => throw Exception(failure.message),
        (List<AnalysisSession> sessions) => currentState.copyWith(sessions: sessions),
      );
    }
  }

  Future<void> setFilter(String? riskLevel) async {
    state = const AsyncValue.loading();
    final currentState = state.valueOrNull ?? HistoryState();
    final nextState = currentState.copyWith(filterRiskLevel: riskLevel);
    state = await AsyncValue.guard(() => _loadSessions(nextState));
  }

  Future<void> setSearchQuery(String query) async {
    state = const AsyncValue.loading();
    final currentState = state.valueOrNull ?? HistoryState();
    final nextState = currentState.copyWith(searchQuery: query);
    state = await AsyncValue.guard(() => _loadSessions(nextState));
  }
}

final historyProvider = AsyncNotifierProvider.autoDispose<HistoryNotifier, HistoryState>(() {
  return HistoryNotifier();
});
