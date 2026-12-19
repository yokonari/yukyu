import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/time_bank.dart';

part 'time_bank_dao.g.dart';

// 時間単位年休(TimeBank)の操作を提供するDAO
@DriftAccessor(tables: [TimeBank])
class TimeBankDao extends DatabaseAccessor<AppDatabase> with _$TimeBankDaoMixin {
  TimeBankDao(super.db);

  // 単一行のIDを固定するための値
  static const int singletonId = 1;

  // 現在の時間残高を取得
  Future<TimeBankData?> getTimeBank() {
    return (select(timeBank)..where((t) => t.id.equals(singletonId)))
        .getSingleOrNull();
  }

  // 単一行を追加
  Future<int> insertTimeBank(TimeBankCompanion entry) {
    return into(timeBank).insert(entry);
  }

  // 単一行を上書き保存
  Future<int> upsertTimeBank(TimeBankCompanion entry) {
    return into(timeBank).insertOnConflictUpdate(entry);
  }

  // 単一行を更新
  Future<bool> updateTimeBank(TimeBankCompanion entry) {
    return update(timeBank).replace(entry);
  }

  // 現在の時間残高の変更を監視(Stream)
  Stream<TimeBankData?> watchTimeBank() {
    return (select(timeBank)..where((t) => t.id.equals(singletonId)))
        .watchSingleOrNull();
  }

  // 時間単位年休データを削除
  Future<int> deleteTimeBank() {
    return delete(timeBank).go();
  }
}
