import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';

import '../styles.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';
import '../providers/database_providers.dart';
import '../utils/linked_leave_balance_calculator.dart';
import '../widgets/app_segmented_button.dart';
import '../widgets/date_field.dart';
import '../widgets/frosted_app_bar.dart';
import '../widgets/selection_field.dart';
import '../widgets/section_card.dart';

class RecordUsageScreen extends ConsumerStatefulWidget {
  const RecordUsageScreen({super.key, this.usage});

  final Usage? usage;

  @override
  ConsumerState<RecordUsageScreen> createState() => _RecordUsageScreenState();
}

enum _UsageUnit { day, hour }

class _RecordUsageScreenState extends ConsumerState<RecordUsageScreen> {
  late DateTime _selectedDate;
  late double _selectedAmount;
  late _UsageUnit _selectedUnit;
  late int _selectedHours;
  DateTimeRange? _selectedRange;
  bool _isRangeMode = false;
  final _memoController = TextEditingController();
  bool _isSaving = false;

  bool get _isEditing => widget.usage != null;

  @override
  void initState() {
    super.initState();
    if (widget.usage != null) {
      _selectedDate = widget.usage!.date;
      _selectedAmount = widget.usage!.amountDay ?? 1.0;
      _selectedUnit = widget.usage!.type == 'hour'
          ? _UsageUnit.hour
          : _UsageUnit.day;
      _selectedHours = widget.usage!.amountHour ?? 1;
      _memoController.text = widget.usage!.memo ?? '';
    } else {
      _selectedDate = DateTime.now();
      _selectedAmount = 1.0;
      _selectedUnit = _UsageUnit.day;
      _selectedHours = 1;
    }
  }

  @override
  void dispose() {
    _memoController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectDateRange() async {
    final db = ref.read(appDatabaseProvider);
    final remainingDays = await _calculateRemainingDays(db);
    if (remainingDays < 2) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('残日数が2日未満のため連休は選択できません')));
      return;
    }
    if (!mounted) return;
    final initialStart = _selectedRange?.start ?? _selectedDate;
    final initialEnd = _selectedRange?.end ?? initialStart;
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      initialDateRange: DateTimeRange(start: initialStart, end: initialEnd),
      helpText: '連休の期間を選択',
      saveText: '決定',
    );
    if (picked == null) return;
    final pickedDays = picked.duration.inDays + 1;
    if (pickedDays > remainingDays) {
      if (!mounted) return;
      final remainingText = remainingDays % 1 == 0
          ? remainingDays.toInt().toString()
          : remainingDays.toStringAsFixed(1);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('連休日数が残日数（$remainingText日）を超えています')),
      );
      return;
    }
    setState(() {
      // 連休選択時は時刻を除去した日付だけを保持する。
      _selectedRange = DateTimeRange(
        start: DateTime(
          picked.start.year,
          picked.start.month,
          picked.start.day,
        ),
        end: DateTime(picked.end.year, picked.end.month, picked.end.day),
      );
      // 範囲選択の先頭日を基準日としてUI表示に使う。
      _selectedDate = _selectedRange!.start;
    });
  }

  Future<void> _saveUsage() async {
    if (_isSaving) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final db = ref.read(appDatabaseProvider);
      final availability = await _loadAvailability(db);
      final isHourUsage = _selectedUnit == _UsageUnit.hour;

      if (isHourUsage && !availability.timeBankEnabled) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('時間単位年休が無効のため記録できません')));
        }
        return;
      }
      if (isHourUsage && _selectedHours > availability.availableHours) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '残時間（${availability.availableHours}時間）を超えているため記録できません',
              ),
            ),
          );
        }
        return;
      }

      // 日付比較のため時刻を除去する。
      final startDateOnly = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
      );
      final allUsages = await db.usagesDao.getAllUsages();
      final remainingDays = availability.availableDays;
      final canUseRangeMode =
          !isHourUsage && !_isEditing && _isRangeMode && remainingDays >= 2;
      // 新規時はスイッチON・残日数2日以上・範囲選択済みならその期間、その他は単日を対象にする。
      final targetDates = _isEditing
          ? [startDateOnly]
          : (!canUseRangeMode || _selectedRange == null
                ? [startDateOnly]
                : _expandRangeDates(_selectedRange!));
      if (canUseRangeMode && targetDates.length > remainingDays) {
        final remainingText = remainingDays % 1 == 0
            ? remainingDays.toInt().toString()
            : remainingDays.toStringAsFixed(1);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('連休日数が残日数（$remainingText日）を超えています')),
          );
          setState(() {
            _isSaving = false;
          });
        }
        return;
      }
      // 連休記録では休暇タイプを全休で固定する。
      final amountDay = canUseRangeMode ? 1.0 : _selectedAmount;
      final requiredDays = canUseRangeMode ? targetDates.length : amountDay;
      if (!isHourUsage && requiredDays > remainingDays) {
        final remainingText = remainingDays % 1 == 0
            ? remainingDays.toInt().toString()
            : remainingDays.toStringAsFixed(1);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('残日数（$remainingText日）を超えているため記録できません')),
          );
        }
        return;
      }
      // 対象日に既存記録がある場合は保存を中止する。
      final conflictDate = targetDates.where((targetDate) {
        return allUsages.any(
          (usage) =>
              usage.date.year == targetDate.year &&
              usage.date.month == targetDate.month &&
              usage.date.day == targetDate.day &&
              (!_isEditing || usage.id != widget.usage!.id),
        );
      }).firstOrNull;
      if (conflictDate != null) {
        final conflictText = DateFormat('yyyy年M月d日').format(conflictDate);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$conflictText にはすでに休暇が記録されています')),
          );
          setState(() {
            _isSaving = false;
          });
        }
        return;
      }
      final memo = _memoController.text.isEmpty ? null : _memoController.text;
      if (_isEditing || !canUseRangeMode) {
        final usage = UsagesCompanion(
          id: Value(_isEditing ? widget.usage!.id : const Uuid().v4()),
          date: Value(startDateOnly),
          type: Value(isHourUsage ? 'hour' : 'day'),
          amountDay: Value(isHourUsage ? null : amountDay),
          amountHour: Value(isHourUsage ? _selectedHours : null),
          memo: Value(memo),
          createdAt: Value(
            _isEditing ? widget.usage!.createdAt : DateTime.now(),
          ),
          updatedAt: Value(DateTime.now()),
        );
        // 時間取得の残高も同一トランザクションで更新する。
        await ref.read(usageRepositoryProvider).upsertUsage(usage);
      } else {
        await db.transaction(() async {
          // 一括記録時は選択した連続日数分をまとめて登録する。
          for (final targetDate in targetDates) {
            await db.usagesDao.insertUsage(
              UsagesCompanion.insert(
                id: const Uuid().v4(),
                date: targetDate,
                type: 'day',
                amountDay: Value(amountDay),
                amountHour: const Value(null),
                memo: Value(memo),
              ),
            );
          }
        });
      }

      if (mounted) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isEditing
                  ? '休暇を更新しました'
                  : (targetDates.length > 1
                        ? '${targetDates.length}日分の休暇を記録しました'
                        : (isHourUsage
                              ? '$_selectedHours時間の休暇を記録しました'
                              : '休暇を記録しました')),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('エラーが発生しました: $e')));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainer,
      appBar: buildFrostedAppBar(
        context: context,
        title: Text(_isEditing ? '有休を編集' : '有休を記録'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        children: [
          SectionCard(
            child: FutureBuilder<double>(
              future: _calculateRemainingDays(db),
              builder: (context, snapshot) {
                final canShowRangeSwitch =
                    !_isEditing &&
                    _selectedUnit == _UsageUnit.day &&
                    (snapshot.data ?? 0) >= 2;
                final isRangeActive = canShowRangeSwitch && _isRangeMode;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (canShowRangeSwitch) ...[
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '連休を取得する',
                              style: theme.textTheme.labelLarge,
                            ),
                          ),
                          Switch(
                            value: _isRangeMode,
                            onChanged: (value) {
                              setState(() {
                                // スイッチOFF時は単日フォームに戻すため範囲選択を解除する。
                                _isRangeMode = value;
                                if (!value) {
                                  _selectedRange = null;
                                }
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    DateField(
                      label: '日付',
                      value: isRangeActive && _selectedRange != null
                          ? _formatRangeWithWeekday(_selectedRange!)
                          : _formatDateWithWeekday(_selectedDate),
                      onTap: (_isEditing || !isRangeActive)
                          ? _selectDate
                          : _selectDateRange,
                      helperText: _isEditing
                          ? '休暇を取得した日を選択してください'
                          : (isRangeActive
                                ? '日付をタップして連休の期間を選択してください'
                                : '休暇を取得した日を選択してください'),
                    ),
                    if (!isRangeActive) ...[
                      const SizedBox(height: AppSpacing.xxl),
                      FutureBuilder<_UsageAvailability>(
                        future: _loadAvailability(db),
                        builder: (context, availabilitySnapshot) {
                          final availability = availabilitySnapshot.data;
                          final canUseHours =
                              availability?.timeBankEnabled == true ||
                              widget.usage?.type == 'hour';
                          if (!canUseHours) {
                            return const SizedBox.shrink();
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('取得単位', style: theme.textTheme.labelLarge),
                              const SizedBox(height: AppSpacing.sm),
                              AppSegmentedButton<_UsageUnit>(
                                segments: const [
                                  ButtonSegment(
                                    value: _UsageUnit.day,
                                    label: Text('日単位'),
                                  ),
                                  ButtonSegment(
                                    value: _UsageUnit.hour,
                                    label: Text('時間単位'),
                                  ),
                                ],
                                selected: {_selectedUnit},
                                onSelectionChanged: (value) {
                                  setState(() {
                                    // 時間単位では連休を利用しない。
                                    _selectedUnit = value.first;
                                    if (_selectedUnit == _UsageUnit.hour) {
                                      _isRangeMode = false;
                                      _selectedRange = null;
                                    }
                                  });
                                },
                              ),
                              const SizedBox(height: AppSpacing.xxl),
                            ],
                          );
                        },
                      ),
                      if (_selectedUnit == _UsageUnit.day)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('休暇タイプ', style: theme.textTheme.labelLarge),
                            const SizedBox(height: AppSpacing.sm),
                            AppSegmentedButton<double>(
                              segments: const [
                                ButtonSegment(value: 1.0, label: Text('全休')),
                                ButtonSegment(value: 0.5, label: Text('半休')),
                              ],
                              selected: {_selectedAmount},
                              onSelectionChanged: (value) {
                                setState(() {
                                  _selectedAmount = value.first;
                                });
                              },
                            ),
                          ],
                        )
                      else
                        FutureBuilder<_UsageAvailability>(
                          future: _loadAvailability(db),
                          builder: (context, availabilitySnapshot) {
                            final availableHours =
                                availabilitySnapshot.data?.availableHours ?? 0;
                            final maxHours = availableHours > _selectedHours
                                ? availableHours
                                : _selectedHours;
                            return SelectionField<int>(
                              key: ValueKey('usage-hours-$maxHours'),
                              label: '取得時間',
                              initialValue: _selectedHours,
                              items: List.generate(
                                maxHours,
                                (index) => DropdownMenuItem(
                                  value: index + 1,
                                  child: Text('${index + 1}時間'),
                                ),
                              ),
                              onChanged: availableHours > 0
                                  ? (value) {
                                      if (value == null) return;
                                      setState(() {
                                        _selectedHours = value;
                                      });
                                    }
                                  : null,
                            );
                          },
                        ),
                    ],
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('メモ（任意）', style: theme.textTheme.labelLarge),
                const SizedBox(height: AppSpacing.sm),
                TextField(
                  controller: _memoController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.standard),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.standard),
                      borderSide: BorderSide(color: theme.colorScheme.outline),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.standard),
                      borderSide: BorderSide(
                        color: theme.colorScheme.primary,
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: theme.colorScheme.raisedSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: FutureBuilder<_UsageAvailability>(
            future: _loadAvailability(db),
            builder: (context, snapshot) {
              final availability = snapshot.data;
              final hasNoRemaining = _selectedUnit == _UsageUnit.hour
                  ? (availability?.availableHours ?? 0) < _selectedHours
                  : (availability?.availableDays ?? 0) < _selectedAmount;
              return FilledButton(
                onPressed: (_isSaving || hasNoRemaining) ? null : _saveUsage,
                style: FilledButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: theme.textTheme.titleMedium?.copyWith(),
                ),
                child: _isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(_isEditing ? '更新する' : '記録する'),
              );
            },
          ),
        ),
      ),
    );
  }

  String _formatDateWithWeekday(DateTime date) {
    // 編集/追加画面の日付表示に曜日を含める。
    final dateText = DateFormat('yyyy年M月d日').format(date);
    const weekdays = ['月', '火', '水', '木', '金', '土', '日'];
    return '$dateText(${weekdays[date.weekday - 1]})';
  }

  List<DateTime> _expandRangeDates(DateTimeRange range) {
    final days = range.duration.inDays + 1;
    // 開始日から終了日までを1日ずつ展開する。
    return List.generate(
      days,
      (index) => DateTime(
        range.start.year,
        range.start.month,
        range.start.day + index,
      ),
    );
  }

  String _formatRangeWithWeekday(DateTimeRange range) {
    // 範囲選択時は「〜」の後で改行して表示を見やすくする。
    return '${_formatDateWithWeekday(range.start)} 〜\n${_formatDateWithWeekday(range.end)}';
  }

  Future<double> _calculateRemainingDays(AppDatabase db) async {
    final balance = LinkedLeaveBalanceCalculator.calculate(
      now: DateTime.now(),
      grants: await db.grantsDao.getAllGrants(),
      usages: await db.usagesDao.getAllUsages(),
      events: await db.hourCarryoverEventsDao.getAllEvents(),
    );
    return balance.remainingDays;
  }

  Future<_UsageAvailability> _loadAvailability(AppDatabase db) async {
    final usages = await db.usagesDao.getAllUsages();
    // 編集時は現在の記録を除外し、変更前の残高へ戻して選択肢を作る。
    final usagesWithoutEditing = _isEditing
        ? usages.where((usage) => usage.id != widget.usage!.id).toList()
        : usages;
    final balance = LinkedLeaveBalanceCalculator.calculate(
      now: DateTime.now(),
      grants: await db.grantsDao.getAllGrants(),
      usages: usagesWithoutEditing,
      events: await db.hourCarryoverEventsDao.getAllEvents(),
    );
    final timeBank = await db.timeBankDao.getTimeBank();
    final totalAvailableHours =
        balance.remainingHours +
        balance.remainingDays.floor() *
            LinkedLeaveBalanceCalculator.hoursPerDay;
    // 1日の取得上限は1日相当の8時間とする。
    final availableHours =
        totalAvailableHours > LinkedLeaveBalanceCalculator.hoursPerDay
        ? LinkedLeaveBalanceCalculator.hoursPerDay
        : totalAvailableHours;
    return _UsageAvailability(
      availableDays: balance.remainingDays,
      availableHours: availableHours,
      timeBankEnabled: timeBank?.enabled ?? false,
    );
  }
}

class _UsageAvailability {
  const _UsageAvailability({
    required this.availableDays,
    required this.availableHours,
    required this.timeBankEnabled,
  });

  final double availableDays;
  final int availableHours;
  final bool timeBankEnabled;
}
