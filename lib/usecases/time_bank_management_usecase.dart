import 'package:drift/drift.dart';

import '../database.dart';

// 時間単位年休の設定変更を扱うUseCase。
class TimeBankManagementUseCase {
  TimeBankManagementUseCase(this.db);

  final AppDatabase db;

  static const int _timeBankId = 1;

  // time_bank の単一行を取得し、未作成なら作成する。
  Future<TimeBankData> getOrCreate() async {
    final existing = await db.timeBankDao.getTimeBank();
    if (existing != null) {
      return existing;
    }

    await db.timeBankDao.insertTimeBank(
      const TimeBankCompanion(
        id: Value(_timeBankId),
        enabled: Value(false),
        remainingHours: Value(0),
      ),
    );
    final created = await db.timeBankDao.getTimeBank();
    return created!;
  }

  // ON/OFF を切り替える(時間取得がある場合はOFF禁止)。
  Future<void> setEnabled(bool enabled) async {
    await db.transaction(() async {
      if (!enabled) {
        final hasHourUsages = await db.usagesDao.hasHourUsages();
        if (hasHourUsages) {
          throw StateError('hour usages exist');
        }
      }

      final current = await getOrCreate();
      await db.timeBankDao.upsertTimeBank(
        TimeBankCompanion(
          id: const Value(_timeBankId),
          enabled: Value(enabled),
          remainingHours: Value(current.remainingHours),
        ),
      );
    });
  }

  // 残時間を直接編集する(0未満は不可)。
  Future<void> setRemainingHours(int hours) async {
    if (hours < 0) {
      throw ArgumentError('remainingHours must be >= 0');
    }

    final current = await getOrCreate();
    await db.timeBankDao.upsertTimeBank(
      TimeBankCompanion(
        id: const Value(_timeBankId),
        enabled: Value(current.enabled),
        remainingHours: Value(hours),
      ),
    );
  }
}
