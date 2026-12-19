import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../daos/time_bank_dao.dart';
import '../database.dart';
import '../providers/database_providers.dart';
import '../styles.dart';
import '../utils/hour_carryover_balance_calculator.dart';
import '../utils/linked_leave_balance_calculator.dart';
import '../widgets/date_field.dart';
import '../widgets/frosted_app_bar.dart';
import '../widgets/selection_field.dart';
import '../widgets/section_card.dart';

class RecordHourCarryoverScreen extends ConsumerStatefulWidget {
  const RecordHourCarryoverScreen({super.key, this.event});

  final HourCarryoverEvent? event;

  @override
  ConsumerState<RecordHourCarryoverScreen> createState() =>
      _RecordHourCarryoverScreenState();
}

class _RecordHourCarryoverScreenState
    extends ConsumerState<RecordHourCarryoverScreen> {
  late DateTime _date;
  late int _hours;
  bool _isSaving = false;

  bool get _isEditing => widget.event != null;

  @override
  void initState() {
    super.initState();
    if (widget.event != null) {
      _date = widget.event!.date;
      _hours = widget.event!.hours;
    } else {
      _date = DateTime.now();
      _hours = 1;
    }
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _date = picked;
      });
    }
  }

  Future<void> _save() async {
    if (_isSaving) return;
    setState(() {
      _isSaving = true;
    });

    try {
      final db = ref.read(appDatabaseProvider);
      final dateOnly = DateTime(_date.year, _date.month, _date.day);
      final eventId = _isEditing ? widget.event!.id : const Uuid().v4();
      final expireDate = HourCarryoverBalanceCalculator.calculateExpireDate(
        dateOnly,
      );
      final allEvents = await db.hourCarryoverEventsDao.getAllEvents();
      final duplicated = allEvents
          .where(
            (e) =>
                e.date.year == dateOnly.year &&
                e.date.month == dateOnly.month &&
                e.date.day == dateOnly.day &&
                (_isEditing ? e.id != widget.event!.id : true),
          )
          .isNotEmpty;
      if (duplicated) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('この日付にはすでに時間繰越が記録されています')),
          );
        }
        return;
      }

      // 失効(1年)と時間取得履歴を加味した残時間を再計算して保存する。
      final nextEvents =
          allEvents
              .where((event) => !_isEditing || event.id != widget.event!.id)
              .toList()
            ..add(
              HourCarryoverEvent(
                id: eventId,
                date: dateOnly,
                expireDate: expireDate,
                hours: _hours,
                createdAt: _isEditing
                    ? widget.event!.createdAt
                    : DateTime.now(),
                updatedAt: DateTime.now(),
              ),
            );
      final allUsages = await db.usagesDao.getAllUsages();
      final balance = LinkedLeaveBalanceCalculator.calculate(
        now: DateTime.now(),
        grants: await db.grantsDao.getAllGrants(),
        events: nextEvents,
        usages: allUsages,
      );
      if (!balance.hasEnoughDays) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('時間取得履歴との整合が取れないため保存できません')),
          );
        }
        return;
      }

      await db.transaction(() async {
        final timeBank = await db.timeBankDao.getTimeBank();

        await db.timeBankDao.upsertTimeBank(
          TimeBankCompanion(
            id: const Value(TimeBankDao.singletonId),
            enabled: Value(timeBank?.enabled ?? true),
            remainingHours: Value(balance.remainingHours),
          ),
        );

        await db.hourCarryoverEventsDao.upsertEvent(
          HourCarryoverEventsCompanion(
            id: Value(eventId),
            date: Value(dateOnly),
            expireDate: Value(expireDate),
            hours: Value(_hours),
            createdAt: _isEditing
                ? Value(widget.event!.createdAt)
                : Value(DateTime.now()),
            updatedAt: Value(DateTime.now()),
          ),
        );
      });

      if (mounted) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_isEditing ? '時間繰越を更新しました' : '時間繰越を追加しました')),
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
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainer,
      appBar: buildFrostedAppBar(
        context: context,
        title: Text(_isEditing ? '時間繰越を編集' : '時間繰越を追加'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DateField(
                  label: '繰越日',
                  value: _formatDateWithWeekday(_date),
                  onTap: _selectDate,
                  helperText: '有休が繰越された日を選択してください',
                ),
                const SizedBox(height: AppSpacing.xxl),
                SelectionField<int>(
                  label: '繰越時間',
                  initialValue: _hours,
                  items: List.generate(
                    7,
                    (index) => DropdownMenuItem(
                      value: index + 1,
                      child: Text('${index + 1}時間'),
                    ),
                  ),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _hours = value;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: FilledButton(
            onPressed: _isSaving ? null : _save,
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
                : Text(_isEditing ? '更新する' : '追加する'),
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
}
