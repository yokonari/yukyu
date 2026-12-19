import 'package:drift/drift.dart';

import '../database.dart';

// 初期行(time_bank/settings)を必要に応じて作成する。
class DatabaseSeedUseCase {
  DatabaseSeedUseCase(this.db);

  final AppDatabase db;

  static const int _singletonId = 1;

  // 既存行が無い場合のみ初期行を作成する。
  Future<void> seedIfNeeded() async {
    await db.transaction(() async {
      final timeBank = await db.timeBankDao.getTimeBank();
      if (timeBank == null) {
        await db.timeBankDao.insertTimeBank(
          const TimeBankCompanion(id: Value(_singletonId)),
        );
      }

      final settings = await db.settingsDao.getSettings();
      if (settings == null) {
        await db.settingsDao.insertSettings(
          const SettingsCompanion(id: Value(_singletonId)),
        );
      }
    });
  }
}
