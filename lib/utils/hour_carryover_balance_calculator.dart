import 'dart:math';

import '../database.dart';

// 時間繰越イベントの残時間を、失効(1年)と時間取得履歴を加味して再計算する。
class HourCarryoverBalanceCalculator {
  const HourCarryoverBalanceCalculator._();

  // 繰越日は日付のみを扱い、失効日は1年後の同日とする。
  static DateTime calculateExpireDate(DateTime carryoverDate) {
    final dateOnly = DateTime(
      carryoverDate.year,
      carryoverDate.month,
      carryoverDate.day,
    );
    return DateTime(dateOnly.year + 1, dateOnly.month, dateOnly.day);
  }

  static HourCarryoverBalanceResult calculate({
    required DateTime now,
    required List<HourCarryoverEvent> events,
    required List<Usage> usages,
  }) {
    final nowDateOnly = DateTime(now.year, now.month, now.day);
    final lots =
        events
            .map(
              (event) => _HourLot(
                eventId: event.id,
                date: _dateOnly(event.date),
                expireDate: _dateOnly(
                  event.expireDate ?? calculateExpireDate(event.date),
                ),
                remainingHours: event.hours,
              ),
            )
            .toList()
          ..sort((a, b) => a.expireDate.compareTo(b.expireDate));

    final hourUsages =
        usages
            .where((usage) => usage.type == 'hour' && usage.amountHour != null)
            .map(
              (usage) => _HourUsage(
                date: _dateOnly(usage.date),
                hours: usage.amountHour!,
              ),
            )
            .toList()
          ..sort((a, b) => a.date.compareTo(b.date));

    var unallocatedUsageHours = 0;
    for (final usage in hourUsages) {
      var need = usage.hours;
      for (final lot in lots) {
        final isEligible =
            !lot.date.isAfter(usage.date) && lot.expireDate.isAfter(usage.date);
        if (!isEligible || need <= 0 || lot.remainingHours <= 0) {
          continue;
        }
        final used = min(need, lot.remainingHours);
        lot.remainingHours -= used;
        need -= used;
      }
      if (need > 0) {
        unallocatedUsageHours += need;
      }
    }

    final remainingByEventId = <String, int>{};
    var totalRemainingHours = 0;
    for (final lot in lots) {
      final isActiveNow =
          !lot.date.isAfter(nowDateOnly) && lot.expireDate.isAfter(nowDateOnly);
      if (!isActiveNow || lot.remainingHours <= 0) {
        continue;
      }
      remainingByEventId[lot.eventId] = lot.remainingHours;
      totalRemainingHours += lot.remainingHours;
    }

    return HourCarryoverBalanceResult(
      remainingHours: totalRemainingHours,
      unallocatedUsageHours: unallocatedUsageHours,
      remainingByEventId: remainingByEventId,
    );
  }

  static DateTime _dateOnly(DateTime value) {
    return DateTime(value.year, value.month, value.day);
  }
}

class HourCarryoverBalanceResult {
  const HourCarryoverBalanceResult({
    required this.remainingHours,
    required this.unallocatedUsageHours,
    required this.remainingByEventId,
  });

  final int remainingHours;
  final int unallocatedUsageHours;
  final Map<String, int> remainingByEventId;
}

class _HourLot {
  _HourLot({
    required this.eventId,
    required this.date,
    required this.expireDate,
    required this.remainingHours,
  });

  final String eventId;
  final DateTime date;
  final DateTime expireDate;
  int remainingHours;
}

class _HourUsage {
  const _HourUsage({required this.date, required this.hours});

  final DateTime date;
  final int hours;
}
