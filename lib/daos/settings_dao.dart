import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/settings.dart';

part 'settings_dao.g.dart';

// 設定(Settings)の操作を提供するDAO
@DriftAccessor(tables: [Settings])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  // 単一行のIDを固定するための値
  static const int singletonId = 1;

  // 現在の設定を取得
  Future<Setting?> getSettings() {
    return (select(
      settings,
    )..where((t) => t.id.equals(singletonId))).getSingleOrNull();
  }

  // 単一行を追加
  Future<int> insertSettings(SettingsCompanion entry) {
    return into(settings).insert(entry);
  }

  // 単一行を上書き保存
  Future<int> upsertSettings(SettingsCompanion entry) {
    return into(settings).insertOnConflictUpdate(entry);
  }

  // 単一行を更新
  Future<bool> updateSettings(SettingsCompanion entry) {
    return update(settings).replace(entry);
  }

  // 設定の変更を監視(Stream)
  Stream<Setting?> watchSettings() {
    return (select(
      settings,
    )..where((t) => t.id.equals(singletonId))).watchSingleOrNull();
  }

  // 選択した外観モードだけを更新する。
  Future<int> setThemeMode(String mode) {
    return (update(settings)..where((t) => t.id.equals(singletonId))).write(
      SettingsCompanion(
        themeMode: Value(mode),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}
