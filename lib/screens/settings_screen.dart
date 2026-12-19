import 'dart:math';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';

import '../styles.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';
import '../providers/database_providers.dart';
import '../utils/hour_carryover_balance_calculator.dart';
import '../utils/linked_leave_balance_calculator.dart';
import '../widgets/app_segmented_button.dart';
import '../widgets/frosted_app_bar.dart';
import '../widgets/section_card.dart';
import 'root_screen.dart';

class SettingsScreen extends HookConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final db = ref.watch(appDatabaseProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainer,
      appBar: buildFrostedAppBar(context: context, title: const Text('設定')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // ライト・ダーク・端末設定連動を切り替える。
          _AppearanceSection(db: db),
          const SizedBox(height: AppSpacing.lg),
          // 時間単位年休の利用設定
          _TimeUnitSection(db: db),
          const SizedBox(height: AppSpacing.lg),
          // 残日数編集
          _RemainingDaysSection(db: db),
          const SizedBox(height: AppSpacing.lg),
          // データ初期化
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('データ初期化', style: theme.textTheme.bodyLarge),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '全データを破棄し、初期設定からやり直します。設定は保持されます。',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _showResetConfirmation(context, db),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                      side: BorderSide(color: theme.colorScheme.error),
                    ),
                    child: const Text('データを初期化'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showResetConfirmation(
    BuildContext context,
    AppDatabase db,
  ) async {
    final theme = Theme.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('データを初期化しますか？'),
        content: const Text(
          '以下のデータが削除されます。\n'
          '・有休付与データ\n'
          '・有休取得履歴\n'
          '・時間単位年休データ\n\n'
          '設定は保持されます。',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.onSurface,
            ),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
            child: const Text('初期化'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    await _resetData(context, db);
  }

  Future<void> _resetData(BuildContext context, AppDatabase db) async {
    // 付与・取得・時間繰越履歴・時間単位年休を削除
    await db.grantsDao.deleteAllGrants();
    await db.usagesDao.deleteAllUsages();
    await db.hourCarryoverEventsDao.deleteAllEvents();
    await db.timeBankDao.deleteTimeBank();

    // 通知キャンセル
    final notifications = FlutterLocalNotificationsPlugin();
    await notifications.cancelAll();

    // TODO: バッジクリア（flutter_app_badgerを使用する場合）
    // FlutterAppBadger.removeBadge();

    if (!context.mounted) return;

    // オンボーディングへ遷移
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const RootScreen()),
      (route) => false,
    );
  }
}

class _AppearanceSection extends StatelessWidget {
  const _AppearanceSection({required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamBuilder<Setting?>(
      stream: db.settingsDao.watchSettings(),
      builder: (context, snapshot) {
        final selectedMode = snapshot.data?.themeMode ?? 'light';
        return SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('外観', style: theme.textTheme.bodyLarge),
              const SizedBox(height: AppSpacing.md),
              AppSegmentedButton<String>(
                // 端末設定への追従を含む3種類から選択できるようにする。
                segments: const [
                  ButtonSegment(value: 'system', label: Text('システム')),
                  ButtonSegment(value: 'light', label: Text('ライト')),
                  ButtonSegment(value: 'dark', label: Text('ダーク')),
                ],
                selected: {selectedMode},
                onSelectionChanged: (selection) {
                  db.settingsDao.setThemeMode(selection.first);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TimeUnitSection extends StatelessWidget {
  const _TimeUnitSection({required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamBuilder<List<Usage>>(
      stream: db.usagesDao.watchAllUsages(),
      builder: (context, usagesSnapshot) {
        if (!usagesSnapshot.hasData) {
          return const SizedBox.shrink();
        }
        return StreamBuilder<TimeBankData?>(
          stream: db.timeBankDao.watchTimeBank(),
          builder: (context, timeBankSnapshot) {
            if (!timeBankSnapshot.hasData) {
              return const SizedBox.shrink();
            }
            return StreamBuilder<List<HourCarryoverEvent>>(
              stream: db.hourCarryoverEventsDao.watchAllEvents(),
              builder: (context, eventsSnapshot) {
                if (!eventsSnapshot.hasData) {
                  return const SizedBox.shrink();
                }
                final usages = usagesSnapshot.data!;
                final events = eventsSnapshot.data!;
                final timeBank = timeBankSnapshot.data;
                final isTimeUnitEnabled = timeBank?.enabled ?? false;
                final remainingHours = _calculateRemainingHours(
                  usages: usages,
                  events: events,
                  enabled: isTimeUnitEnabled,
                );

                return SectionCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '時間単位年休を使用する',
                              style: theme.textTheme.bodyLarge,
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              isTimeUnitEnabled
                                  ? '使用中（残時間: $remainingHours時間）'
                                  : '使用しない',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: isTimeUnitEnabled,
                        onChanged: (value) async {
                          await _updateTimeUnitEnabled(
                            context,
                            enabled: value,
                            currentEnabled: isTimeUnitEnabled,
                            remainingHours: remainingHours,
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  int _calculateRemainingHours({
    required List<Usage> usages,
    required List<HourCarryoverEvent> events,
    required bool enabled,
  }) {
    if (!enabled) return 0;
    final balance = LinkedLeaveBalanceCalculator.calculate(
      now: DateTime.now(),
      grants: const [],
      events: events,
      usages: usages,
    );
    return balance.remainingHours;
  }

  Future<void> _updateTimeUnitEnabled(
    BuildContext context, {
    required bool enabled,
    required bool currentEnabled,
    required int remainingHours,
  }) async {
    if (enabled == currentEnabled) return;

    if (!enabled && remainingHours > 0) {
      // OFF時は残時間削除の確認を必ず挟む。
      final approved = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('時間単位年休を無効にしますか？'),
          content: Text('現在$remainingHours時間残っています。無効にすると残時間は削除されます。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('キャンセル'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      if (approved != true) {
        return;
      }
    }

    await db.transaction(() async {
      if (!enabled) {
        // OFF時は時間繰越イベントと残時間をクリアする。
        await db.hourCarryoverEventsDao.deleteAllEvents();
      }
      await db.timeBankDao.upsertTimeBank(
        TimeBankCompanion(
          id: const Value(1),
          enabled: Value(enabled),
          remainingHours: Value(enabled ? remainingHours : 0),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });

    if (context.mounted) {
      final message = enabled ? '時間単位年休を有効化しました' : '時間単位年休を無効化し、残時間を削除しました';
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }
}

class _RemainingDaysSection extends StatelessWidget {
  const _RemainingDaysSection({required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamBuilder<List<Grant>>(
      stream: db.grantsDao.watchAllGrants(),
      builder: (context, grantsSnapshot) {
        if (!grantsSnapshot.hasData) {
          return const SizedBox.shrink();
        }
        return StreamBuilder<List<Usage>>(
          stream: db.usagesDao.watchAllUsages(),
          builder: (context, usagesSnapshot) {
            if (!usagesSnapshot.hasData) {
              return const SizedBox.shrink();
            }
            return StreamBuilder<TimeBankData?>(
              stream: db.timeBankDao.watchTimeBank(),
              builder: (context, timeBankSnapshot) {
                if (!timeBankSnapshot.hasData) {
                  return const SizedBox.shrink();
                }
                return StreamBuilder<List<HourCarryoverEvent>>(
                  stream: db.hourCarryoverEventsDao.watchAllEvents(),
                  builder: (context, eventsSnapshot) {
                    if (!eventsSnapshot.hasData) {
                      return const SizedBox.shrink();
                    }
                    final timeBank = timeBankSnapshot.data;
                    final events = eventsSnapshot.data!;
                    final usages = usagesSnapshot.data!;
                    final remainingDays = _calculateRemainingDays(
                      grantsSnapshot.data!,
                      usages,
                      events,
                    );
                    final remainingHours = _calculateRemainingHours(
                      usages: usages,
                      events: events,
                      enabled: timeBank?.enabled ?? false,
                    );
                    // 付与日数の合計を残日数編集の上限として使用する
                    final maxRemainingDays = grantsSnapshot.data!.fold<double>(
                      0,
                      (sum, grant) => sum + grant.grantedDays,
                    );
                    final maxWholeDays = max(0, maxRemainingDays.floor());
                    // 上限を超える既存値でもドロップダウン表示が崩れないように補正する
                    final selectedWholeDays = remainingDays.floor().clamp(
                      0,
                      maxWholeDays,
                    );
                    // 現在値が上限を超えていても選択UIを崩さない。
                    final maxHourOption = max(7, remainingHours);
                    final selectedHours = remainingHours.clamp(
                      0,
                      maxHourOption,
                    );
                    return SectionCard(
                      child: Column(
                        children: [
                          // 見出しは通常のテキストとして表示する
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '残日数の編集',
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          // ダイアログを使わず、セクション内で残日数を直接編集する
                          Row(
                            children: [
                              Expanded(
                                // FormFieldの状態を更新できるようにキーを付与する
                                child: DropdownButtonFormField<int>(
                                  key: ValueKey(selectedWholeDays),
                                  initialValue: selectedWholeDays,
                                  // 展開後のメニューを入力欄より明るくして区別する。
                                  dropdownColor: theme.colorScheme.menuSurface,
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.standard,
                                  ),
                                  decoration: InputDecoration(
                                    border: const OutlineInputBorder(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(AppRadius.pill),
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(AppRadius.pill),
                                      ),
                                      borderSide: BorderSide(
                                        color: theme.colorScheme.outline,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(AppRadius.pill),
                                      ),
                                      borderSide: BorderSide(
                                        color: theme.colorScheme.primary,
                                        width: 2,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: theme.colorScheme.raisedSurface,
                                  ),
                                  items: List.generate(
                                    maxWholeDays + 1,
                                    (i) => DropdownMenuItem(
                                      value: i,
                                      child: Text('$i日'),
                                    ),
                                  ),
                                  onChanged: (value) {
                                    if (value == null) return;
                                    final hasHalf =
                                        (remainingDays - remainingDays.floor())
                                            .abs() >
                                        0.1;
                                    final newDays =
                                        (value + (hasHalf ? 0.5 : 0.0)).clamp(
                                          0.0,
                                          maxRemainingDays,
                                        );
                                    _updateRemainingDays(
                                      context,
                                      remainingDays,
                                      newDays,
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: AppSpacing.lg),
                              Column(
                                children: [
                                  const Text('半日'),
                                  Switch(
                                    value:
                                        (remainingDays - remainingDays.floor())
                                            .abs() >
                                        0.1,
                                    onChanged: (value) {
                                      final whole = remainingDays.floor();
                                      final newDays =
                                          (whole + (value ? 0.5 : 0.0)).clamp(
                                            0.0,
                                            maxRemainingDays,
                                          );
                                      _updateRemainingDays(
                                        context,
                                        remainingDays,
                                        newDays,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          if (timeBank?.enabled ?? false) ...[
                            const SizedBox(height: AppSpacing.lg),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                '残時間',
                                style: theme.textTheme.labelLarge,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            DropdownButtonFormField<int>(
                              key: ValueKey(selectedHours),
                              initialValue: selectedHours,
                              // 展開後のメニューを入力欄より明るくして区別する。
                              dropdownColor: theme.colorScheme.menuSurface,
                              borderRadius: BorderRadius.circular(
                                AppRadius.standard,
                              ),
                              decoration: InputDecoration(
                                border: const OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(AppRadius.pill),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(AppRadius.pill),
                                  ),
                                  borderSide: BorderSide(
                                    color: theme.colorScheme.outline,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(AppRadius.pill),
                                  ),
                                  borderSide: BorderSide(
                                    color: theme.colorScheme.primary,
                                    width: 2,
                                  ),
                                ),
                                filled: true,
                                fillColor: theme.colorScheme.raisedSurface,
                              ),
                              items: List.generate(
                                maxHourOption + 1,
                                (i) => DropdownMenuItem(
                                  value: i,
                                  child: Text('$i時間'),
                                ),
                              ),
                              onChanged: (value) {
                                if (value == null) return;
                                _updateRemainingHours(
                                  context,
                                  currentHours: remainingHours,
                                  newHours: value,
                                  events: events,
                                  usages: usages,
                                  timeBank: timeBank,
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  double _calculateRemainingDays(
    List<Grant> grants,
    List<Usage> usages,
    List<HourCarryoverEvent> events,
  ) {
    return LinkedLeaveBalanceCalculator.calculate(
      now: DateTime.now(),
      grants: grants,
      usages: usages,
      events: events,
    ).remainingDays;
  }

  String _formatDays(double days) {
    if (days <= 0) return '0日';
    final whole = days.floor();
    final hasHalf = (days - whole).abs() > 0.1;
    if (whole == 0 && hasHalf) return '半日';
    if (hasHalf) return '$whole日半';
    return '$whole日';
  }

  int _calculateRemainingHours({
    required List<Usage> usages,
    required List<HourCarryoverEvent> events,
    required bool enabled,
  }) {
    if (!enabled) return 0;
    final balance = LinkedLeaveBalanceCalculator.calculate(
      now: DateTime.now(),
      grants: const [],
      events: events,
      usages: usages,
    );
    return balance.remainingHours;
  }

  Future<void> _updateRemainingDays(
    BuildContext context,
    double currentDays,
    double newDays,
  ) async {
    final diff = newDays - currentDays;
    if (diff.abs() < 0.01) return;

    if (diff > 0) {
      // 残日数を増やす → 使用済みを減らす → isInitial=trueのusageを削除
      await _removeInitialUsages(diff);
    } else {
      // 残日数を減らす → 使用済みを増やす → isInitial=trueのusageを追加
      await _addInitialUsages(-diff);
    }

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('残日数を${_formatDays(newDays)}に変更しました')),
      );
    }
  }

  Future<void> _updateRemainingHours(
    BuildContext context, {
    required int currentHours,
    required int newHours,
    required List<HourCarryoverEvent> events,
    required List<Usage> usages,
    required TimeBankData? timeBank,
  }) async {
    if (newHours == currentHours) return;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final diff = newHours - currentHours;

    await db.transaction(() async {
      final balance = HourCarryoverBalanceCalculator.calculate(
        now: now,
        events: events,
        usages: usages,
      );
      final activeEvents =
          events.where((event) {
            final eventDate = _dateOnly(event.date);
            final expireDate = _resolveHourExpireDate(event);
            return !eventDate.isAfter(today) && expireDate.isAfter(today);
          }).toList()..sort(
            (a, b) =>
                _resolveHourExpireDate(a).compareTo(_resolveHourExpireDate(b)),
          );

      if (diff > 0) {
        // 残時間を増やす場合は最も失効が遅いロットへ加算する。
        if (activeEvents.isEmpty) {
          await _upsertHourCarryoverByDate(date: today, hours: diff);
        } else {
          final target = activeEvents.last;
          await db.hourCarryoverEventsDao.updateEvent(
            HourCarryoverEventsCompanion(
              id: Value(target.id),
              date: Value(target.date),
              expireDate: Value(_resolveHourExpireDate(target)),
              hours: Value(target.hours + diff),
              createdAt: Value(target.createdAt),
              updatedAt: Value(DateTime.now()),
            ),
          );
        }
      } else {
        // 残時間を減らす場合は残っているロットから逆順で差し引く。
        var need = -diff;
        for (final event in activeEvents.reversed) {
          if (need <= 0) break;
          final eventRemaining = balance.remainingByEventId[event.id] ?? 0;
          if (eventRemaining <= 0) continue;
          final reducible = min(eventRemaining, need);
          final nextHours = event.hours - reducible;
          if (nextHours > 0) {
            await db.hourCarryoverEventsDao.updateEvent(
              HourCarryoverEventsCompanion(
                id: Value(event.id),
                date: Value(event.date),
                expireDate: Value(_resolveHourExpireDate(event)),
                hours: Value(nextHours),
                createdAt: Value(event.createdAt),
                updatedAt: Value(DateTime.now()),
              ),
            );
          } else {
            await db.hourCarryoverEventsDao.deleteEvent(event.id);
          }
          need -= reducible;
        }
      }

      final updatedEvents = await db.hourCarryoverEventsDao.getAllEvents();
      final updatedUsages = await db.usagesDao.getAllUsages();
      final updatedBalance = LinkedLeaveBalanceCalculator.calculate(
        now: DateTime.now(),
        grants: await db.grantsDao.getAllGrants(),
        events: updatedEvents,
        usages: updatedUsages,
      );
      await db.timeBankDao.upsertTimeBank(
        TimeBankCompanion(
          id: const Value(1),
          enabled: Value(timeBank?.enabled ?? true),
          remainingHours: Value(updatedBalance.remainingHours),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });

    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('残時間を$newHours時間に変更しました')));
    }
  }

  Future<void> _upsertHourCarryoverByDate({
    required DateTime date,
    required int hours,
  }) async {
    if (hours <= 0) return;
    final existing = await db.hourCarryoverEventsDao.getEventByDate(date);
    if (existing != null) {
      await db.hourCarryoverEventsDao.updateEvent(
        HourCarryoverEventsCompanion(
          id: Value(existing.id),
          date: Value(date),
          expireDate: Value(
            HourCarryoverBalanceCalculator.calculateExpireDate(date),
          ),
          hours: Value(existing.hours + hours),
          createdAt: Value(existing.createdAt),
          updatedAt: Value(DateTime.now()),
        ),
      );
      return;
    }
    await db.hourCarryoverEventsDao.insertEvent(
      HourCarryoverEventsCompanion.insert(
        id: const Uuid().v4(),
        date: date,
        expireDate: Value(
          HourCarryoverBalanceCalculator.calculateExpireDate(date),
        ),
        hours: hours,
      ),
    );
  }

  DateTime _resolveHourExpireDate(HourCarryoverEvent event) {
    return event.expireDate ??
        HourCarryoverBalanceCalculator.calculateExpireDate(event.date);
  }

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  Future<void> _addInitialUsages(double days) async {
    // 残日数を減らすためにisInitial=trueのusageを追加する。
    final today = DateTime.now();
    var remaining = days;
    // usages.date はUNIQUEのため、既存履歴と重複しない日付を選ぶ。
    final usedDateKeys = (await db.usagesDao.getAllUsages())
        .map((usage) => _dateKey(usage.date))
        .toSet();
    var candidateDate = DateTime(today.year, today.month, today.day);

    while (remaining > 0) {
      while (usedDateKeys.contains(_dateKey(candidateDate))) {
        candidateDate = candidateDate.subtract(const Duration(days: 1));
      }
      final amount = remaining >= 1.0 ? 1.0 : 0.5;
      await db.usagesDao.upsertUsage(
        UsagesCompanion.insert(
          id: const Uuid().v4(),
          date: candidateDate,
          type: 'day',
          amountDay: Value(amount),
          isInitial: const Value(true),
        ),
      );
      usedDateKeys.add(_dateKey(candidateDate));
      remaining -= amount;
      candidateDate = candidateDate.subtract(const Duration(days: 1));
    }
  }

  Future<void> _removeInitialUsages(double days) async {
    // 残日数を増やすため、初期調整用の取得履歴を必要な量だけ戻す。
    final initialUsages = await db.usagesDao.getInitialUsages();
    var remaining = days;

    for (final usage in initialUsages) {
      if (remaining <= 0) break;
      final amount = usage.amountDay ?? 0;
      if (amount <= remaining) {
        await db.usagesDao.deleteUsage(usage.id);
        remaining -= amount;
        continue;
      }

      // 0.5日だけ戻す場合、1日分の履歴を削除せず半日に縮める。
      await db.usagesDao.updateUsage(
        usage
            .copyWith(
              amountDay: Value(amount - remaining),
              updatedAt: DateTime.now(),
            )
            .toCompanion(true),
      );
      remaining = 0;
    }
  }

  String _dateKey(DateTime date) {
    // 日付のみの一致判定に使うキー。
    return '${date.year}-${date.month}-${date.day}';
  }
}
