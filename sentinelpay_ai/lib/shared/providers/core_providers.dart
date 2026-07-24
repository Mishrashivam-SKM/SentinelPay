import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:sqflite/sqflite.dart';
import '../../core/database/database_engine.dart';
import '../../core/database/sqlite_database_engine.dart';
import '../../core/database/database_helper.dart';
import '../../core/utils/logger.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/analysis/data/datasources/risk_local_datasource.dart';
import '../../features/analysis/data/repositories/risk_repository_impl.dart';
import '../../features/analysis/domain/repositories/risk_repository.dart';
import '../../features/history/data/datasources/transaction_local_datasource.dart';
import '../../features/history/data/repositories/transaction_repository_impl.dart';
import '../../features/history/domain/repositories/transaction_repository.dart';
import '../../features/analysis/data/datasources/analysis_session_local_datasource.dart';
import '../../features/analysis/data/repositories/analysis_session_repository_impl.dart';
import '../../features/analysis/domain/repositories/analysis_session_repository.dart';
import '../../features/dashboard/data/datasources/dashboard_local_datasource.dart';
import '../../features/dashboard/data/repositories/dashboard_repository_impl.dart';
import '../../features/dashboard/domain/repositories/dashboard_repository.dart';

// --- Core Providers ---

final loggerProvider = Provider<Logger>((ref) => AppLogger);

final databaseEngineProvider = Provider<DatabaseEngine<Database>>((ref) {
  return SQLiteDatabaseEngine();
});

final databaseHelperProvider = Provider<DatabaseHelper>((ref) {
  final engine = ref.watch(databaseEngineProvider);
  return DatabaseHelper(engine: engine);
});

final databaseProvider = FutureProvider<Database>((ref) async {
  final helper = ref.watch(databaseHelperProvider);
  return await helper.database;
});

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final localAuthProvider = Provider<LocalAuthentication>((ref) {
  return LocalAuthentication();
});

// --- Data Source Providers ---

final authLocalDataSourceProvider = FutureProvider<AuthLocalDataSource>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  final secureStorage = ref.watch(secureStorageProvider);
  return AuthLocalDataSourceImpl(database: db, secureStorage: secureStorage);
});

final riskLocalDataSourceProvider = FutureProvider<RiskLocalDataSource>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  return RiskLocalDataSourceImpl(database: db);
});

final transactionLocalDataSourceProvider = FutureProvider<TransactionLocalDataSource>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  return TransactionLocalDataSourceImpl(database: db);
});

final analysisSessionLocalDataSourceProvider = FutureProvider<AnalysisSessionLocalDataSource>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  return AnalysisSessionLocalDataSourceImpl(database: db);
});

final dashboardLocalDataSourceProvider = FutureProvider<DashboardLocalDataSource>((ref) async {
  final db = await ref.watch(databaseProvider.future);
  return DashboardLocalDataSourceImpl(database: db);
});

// --- Repository Providers ---

final authRepositoryProvider = FutureProvider<AuthRepository>((ref) async {
  final localDataSource = await ref.watch(authLocalDataSourceProvider.future);
  final localAuth = ref.watch(localAuthProvider);
  return AuthRepositoryImpl(
    localDataSource: localDataSource,
    localAuth: localAuth,
  );
});

final riskRepositoryProvider = FutureProvider<RiskRepository>((ref) async {
  final localDataSource = await ref.watch(riskLocalDataSourceProvider.future);
  return RiskRepositoryImpl(localDataSource: localDataSource);
});

final transactionRepositoryProvider = FutureProvider<TransactionRepository>((ref) async {
  final localDataSource = await ref.watch(transactionLocalDataSourceProvider.future);
  return TransactionRepositoryImpl(localDataSource: localDataSource);
});

final analysisSessionRepositoryProvider = FutureProvider<AnalysisSessionRepository>((ref) async {
  final localDataSource = await ref.watch(analysisSessionLocalDataSourceProvider.future);
  return AnalysisSessionRepositoryImpl(localDataSource: localDataSource);
});

final dashboardRepositoryProvider = FutureProvider<DashboardRepository>((ref) async {
  final localDataSource = await ref.watch(dashboardLocalDataSourceProvider.future);
  return DashboardRepositoryImpl(localDataSource: localDataSource);
});
