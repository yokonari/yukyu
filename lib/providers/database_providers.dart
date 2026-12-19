import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../database.dart';
import '../repositories/usage_repository.dart';
import '../usecases/database_seed_usecase.dart';
import '../usecases/time_bank_management_usecase.dart';
import '../usecases/time_bank_usage_usecase.dart';

part 'database_providers.g.dart';

// DBインスタンスを提供し、破棄時にクローズする。
@riverpod
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}

// 時間単位年休と取得更新のUseCaseを提供する。
@riverpod
TimeBankUsageUseCase timeBankUsageUseCase(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return TimeBankUsageUseCase(db);
}

// 取得更新のRepositoryを提供する。
@riverpod
UsageRepository usageRepository(Ref ref) {
  final useCase = ref.watch(timeBankUsageUseCaseProvider);
  return UsageRepository(useCase);
}

// 初期データ作成のUseCaseを提供する。
@riverpod
DatabaseSeedUseCase databaseSeedUseCase(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return DatabaseSeedUseCase(db);
}

// time_bank 設定変更のUseCaseを提供する。
@riverpod
TimeBankManagementUseCase timeBankManagementUseCase(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return TimeBankManagementUseCase(db);
}

// 起動時に初期データを作成する。
@riverpod
Future<void> databaseSeedRunner(Ref ref) async {
  final seedUseCase = ref.watch(databaseSeedUseCaseProvider);
  await seedUseCase.seedIfNeeded();
}
