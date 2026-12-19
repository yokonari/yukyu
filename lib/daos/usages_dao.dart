import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/usages.dart';

part 'usages_dao.g.dart';

// 取得履歴(Usages)の操作を提供するDAO
@DriftAccessor(tables: [Usages])
class UsagesDao extends DatabaseAccessor<AppDatabase> with _$UsagesDaoMixin {
  UsagesDao(super.db);

  // 全ての取得履歴を取得(日付昇順)
  Future<List<Usage>> getAllUsages() {
    return (select(
      usages,
    )..orderBy([(t) => OrderingTerm.asc(t.date)])).get();
  }

  // IDで特定の取得履歴を取得
  Future<Usage?> getUsageById(String id) {
    return (select(usages)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // 日付で特定の取得履歴を取得(同日1件)
  Future<Usage?> getUsageByDate(DateTime date) {
    return (select(usages)..where((t) => t.date.equals(date)))
        .getSingleOrNull();
  }

  // 新規取得履歴を追加
  Future<int> insertUsage(UsagesCompanion usage) {
    return into(usages).insert(usage);
  }

  // 日付のUNIQUE制約に合わせて上書き保存
  Future<int> upsertUsage(UsagesCompanion usage) {
    return into(usages).insertOnConflictUpdate(usage);
  }

  // 既存の取得履歴を更新
  Future<bool> updateUsage(UsagesCompanion usage) {
    return update(usages).replace(usage);
  }

  // 取得履歴を削除
  Future<int> deleteUsage(String id) {
    return (delete(usages)..where((t) => t.id.equals(id))).go();
  }

  // 取得履歴の変更を監視(Stream)
  Stream<List<Usage>> watchAllUsages() {
    return (select(
      usages,
    )..orderBy([(t) => OrderingTerm.asc(t.date)])).watch();
  }

  // 時間取得が存在するかを確認
  Future<bool> hasHourUsages() async {
    final result =
        await (select(usages)
              ..where((t) => t.type.equals('hour'))
              ..limit(1))
            .getSingleOrNull();
    return result != null;
  }

  // 全ての取得履歴を削除
  Future<int> deleteAllUsages() {
    return delete(usages).go();
  }

  // 初期設定フラグがtrueのレコードを取得（日付降順）
  Future<List<Usage>> getInitialUsages() {
    return (select(usages)
          ..where((t) => t.isInitial.equals(true))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .get();
  }

  // 初期設定フラグがtrueのレコードを指定件数削除（新しい順）
  Future<void> deleteInitialUsages(int count) async {
    final initialUsages = await getInitialUsages();
    final toDelete = initialUsages.take(count).toList();
    for (final usage in toDelete) {
      await deleteUsage(usage.id);
    }
  }
}
