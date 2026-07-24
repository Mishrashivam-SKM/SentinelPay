import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/dashboard_summary_entity.dart';
import '../../domain/usecases/get_dashboard_summary_usecase.dart';

import '../../../../shared/providers/core_providers.dart';
final dashboardSummaryProvider = FutureProvider<DashboardSummaryEntity>((ref) async {
  final repository = await ref.watch(dashboardRepositoryProvider.future);
  final usecase = GetDashboardSummaryUseCase(repository);
  final result = await usecase.execute();
  return result.fold(
    (failure) => throw Exception(failure.message),
    (summary) => summary,
  );
});
