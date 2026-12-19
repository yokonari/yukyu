import '../usecases/time_bank_usage_usecase.dart';
import '../database.dart';

// 取得の更新操作をまとめたRepository。
class UsageRepository {
  UsageRepository(this._useCase);

  final TimeBankUsageUseCase _useCase;

  // 取得の追加/編集を行う。
  Future<void> upsertUsage(UsagesCompanion usage) {
    return _useCase.upsertUsageWithTimeBank(usage);
  }

  // 取得の削除を行う。
  Future<void> deleteUsageById(String id) {
    return _useCase.deleteUsageWithTimeBankById(id);
  }
}
