import 'package:drift/drift.dart';

import '../database.dart';
import '../utils/linked_leave_balance_calculator.dart';

// 時間単位年休の残高と取得履歴を同一トランザクションで更新する。
class TimeBankUsageUseCase {
  TimeBankUsageUseCase(this.db);

  final AppDatabase db;

  static const int _timeBankId = 1;

  // 取得履歴の追加/編集を行い、時間取得なら残高を差分更新する。
  Future<void> upsertUsageWithTimeBank(UsagesCompanion newUsage) async {
    if (!newUsage.date.present) {
      throw ArgumentError('date is required');
    }
    if (!newUsage.type.present) {
      throw ArgumentError('type is required');
    }

    await db.transaction(() async {
      final isNewHour = _isHourUsage(newUsage);
      final timeBank = await _getOrCreateTimeBank();
      if (isNewHour && !timeBank.enabled) {
        throw StateError('time_bank is disabled');
      }

      await db.usagesDao.upsertUsage(newUsage);
      await _syncLinkedBalance(timeBank);
    });
  }

  // 取得履歴の削除を行い、時間取得なら残高を戻す。
  Future<void> deleteUsageWithTimeBankById(String id) async {
    await db.transaction(() async {
      final existing = await db.usagesDao.getUsageById(id);
      if (existing == null) {
        return;
      }

      final timeBank = await _getOrCreateTimeBank();
      await db.usagesDao.deleteUsage(id);
      await _syncLinkedBalance(timeBank);
    });
  }

  bool _isHourUsage(UsagesCompanion usage) {
    return usage.type.value == 'hour';
  }

  Future<TimeBankData> _getOrCreateTimeBank() async {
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

  Future<void> _syncLinkedBalance(TimeBankData timeBank) async {
    final balance = LinkedLeaveBalanceCalculator.calculate(
      now: DateTime.now(),
      grants: await db.grantsDao.getAllGrants(),
      usages: await db.usagesDao.getAllUsages(),
      events: await db.hourCarryoverEventsDao.getAllEvents(),
    );
    if (!balance.hasEnoughDays) {
      throw StateError('remaining_days would be negative');
    }
    await db.timeBankDao.upsertTimeBank(
      TimeBankCompanion(
        id: const Value(_timeBankId),
        enabled: Value(timeBank.enabled),
        remainingHours: Value(balance.remainingHours),
      ),
    );
  }
}
