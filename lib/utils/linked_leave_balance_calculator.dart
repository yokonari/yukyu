import 'dart:math';

import '../database.dart';
import 'hour_carryover_balance_calculator.dart';

// 日単位残高と時間単位残高を、1日8時間として連動計算する。
class LinkedLeaveBalanceCalculator {
  const LinkedLeaveBalanceCalculator._();

  static const int hoursPerDay = 8;

  static LinkedLeaveBalanceResult calculate({
    required DateTime now,
    required List<Grant> grants,
    required List<Usage> usages,
    required List<HourCarryoverEvent> events,
  }) {
    final activeGrants =
        grants.where((grant) => grant.expireDate.isAfter(now)).toList()
          ..sort((a, b) => a.expireDate.compareTo(b.expireDate));
    final dayUsageTotal = usages
        .where((usage) => usage.type == 'day')
        .fold<double>(0, (sum, usage) => sum + (usage.amountDay ?? 0));
    final grantedDays = activeGrants.fold<double>(
      0,
      (sum, grant) => sum + grant.grantedDays,
    );
    final daysBeforeHourConversion = max(grantedDays - dayUsageTotal, 0.0);

    final hourBalance = HourCarryoverBalanceCalculator.calculate(
      now: now,
      events: events,
      usages: usages,
    );
    var convertedDays =
        (hourBalance.unallocatedUsageHours + hoursPerDay - 1) ~/ hoursPerDay;
    var remainingHours =
        hourBalance.remainingHours +
        convertedDays * hoursPerDay -
        hourBalance.unallocatedUsageHours;

    // 端数同士で1日分になった場合は日数へ戻して正規化する。
    while (remainingHours >= hoursPerDay && convertedDays > 0) {
      remainingHours -= hoursPerDay;
      convertedDays--;
    }

    final hasEnoughDays = daysBeforeHourConversion >= convertedDays;
    return LinkedLeaveBalanceResult(
      remainingDays: max(daysBeforeHourConversion - convertedDays, 0.0),
      remainingHours: remainingHours,
      convertedDays: convertedDays,
      hasEnoughDays: hasEnoughDays,
      hourBalance: hourBalance,
    );
  }
}

class LinkedLeaveBalanceResult {
  const LinkedLeaveBalanceResult({
    required this.remainingDays,
    required this.remainingHours,
    required this.convertedDays,
    required this.hasEnoughDays,
    required this.hourBalance,
  });

  final double remainingDays;
  final int remainingHours;
  final int convertedDays;
  final bool hasEnoughDays;
  final HourCarryoverBalanceResult hourBalance;
}
