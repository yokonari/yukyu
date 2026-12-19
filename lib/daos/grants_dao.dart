import 'package:drift/drift.dart';
import '../database.dart';
import '../tables/grants.dart';

part 'grants_dao.g.dart';

// 有給付与ロット(Grants)の操作を提供するDAO
@DriftAccessor(tables: [Grants])
class GrantsDao extends DatabaseAccessor<AppDatabase> with _$GrantsDaoMixin {
  GrantsDao(super.db);

  // 全ての付与ロットを取得(失効日昇順)
  // 再計算アルゴリズムで使用
  Future<List<Grant>> getAllGrants() {
    return (select(
      grants,
    )..orderBy([(t) => OrderingTerm.asc(t.expireDate)])).get();
  }

  // 有効期限が未来の付与ロットのみを取得
  Future<List<Grant>> getActiveGrants() {
    final now = DateTime.now();
    return (select(grants)
          ..where((t) => t.expireDate.isBiggerThanValue(now))
          ..orderBy([(t) => OrderingTerm.asc(t.expireDate)]))
        .get();
  }

  // IDで特定の付与ロットを取得
  Future<Grant?> getGrantById(String id) {
    return (select(grants)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  // 新規付与ロットを追加
  Future<int> insertGrant(GrantsCompanion grant) {
    return into(grants).insert(grant);
  }

  // 既存の付与ロットを更新
  Future<bool> updateGrant(GrantsCompanion grant) {
    return update(grants).replace(grant);
  }

  // 付与ロットを削除
  Future<int> deleteGrant(String id) {
    return (delete(grants)..where((t) => t.id.equals(id))).go();
  }

  // 付与ロットの変更を監視(Stream)
  Stream<List<Grant>> watchAllGrants() {
    return (select(
      grants,
    )..orderBy([(t) => OrderingTerm.asc(t.expireDate)])).watch();
  }

  // 全ての付与ロットを削除
  Future<int> deleteAllGrants() {
    return delete(grants).go();
  }
}
