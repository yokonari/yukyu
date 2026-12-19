import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';

import '../styles.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../database.dart';
import '../providers/database_providers.dart';
import '../widgets/date_field.dart';
import '../widgets/frosted_app_bar.dart';
import '../widgets/section_card.dart';

class RecordGrantScreen extends ConsumerStatefulWidget {
  const RecordGrantScreen({super.key, this.grant});

  final Grant? grant;

  @override
  ConsumerState<RecordGrantScreen> createState() => _RecordGrantScreenState();
}

class _RecordGrantScreenState extends ConsumerState<RecordGrantScreen> {
  late DateTime _grantDate;
  late double _grantedDays;
  bool _isSaving = false;

  bool get _isEditing => widget.grant != null;
  bool get _isCarryover => widget.grant?.grantKind == 'carryover';

  @override
  void initState() {
    super.initState();
    if (widget.grant != null) {
      _grantDate = widget.grant!.grantDate;
      _grantedDays = widget.grant!.grantedDays;
    } else {
      _grantDate = DateTime.now();
      _grantedDays = 10;
    }
  }

  Future<void> _selectGrantDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _grantDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _grantDate = picked;
      });
    }
  }

  Future<void> _saveGrant() async {
    if (_isSaving) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final db = ref.read(appDatabaseProvider);

      final grantDateOnly = DateTime(
        _grantDate.year,
        _grantDate.month,
        _grantDate.day,
      );
      final expireYears = _isCarryover ? 1 : 2;
      final expireDateOnly = DateTime(
        grantDateOnly.year + expireYears,
        grantDateOnly.month,
        grantDateOnly.day,
      );

      final grant = GrantsCompanion(
        id: Value(_isEditing ? widget.grant!.id : const Uuid().v4()),
        grantDate: Value(grantDateOnly),
        grantedDays: Value(_grantedDays),
        expireDate: Value(expireDateOnly),
        // 編集時は既存の種別を保持し、新規追加は通常付与として保存する。
        grantKind: Value(_isEditing ? widget.grant!.grantKind : 'regular'),
        createdAt: _isEditing
            ? Value(widget.grant!.createdAt)
            : Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      );

      if (_isEditing) {
        await db.grantsDao.updateGrant(grant);
      } else {
        await db.grantsDao.insertGrant(grant);
      }

      if (mounted) {
        Navigator.of(context).pop(true);
        final savedMessage = _isEditing
            ? (_isCarryover ? '繰越を更新しました' : '付与を更新しました')
            : '付与を追加しました';
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(savedMessage)));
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
    const maxWholeDays = 30;
    // 設定画面の残日数調整と同じ操作感に揃える。
    final selectedWholeDays = _grantedDays.floor().clamp(0, maxWholeDays);
    final hasHalf = (_grantedDays - _grantedDays.floor()).abs() > 0.1;
    final title = _isEditing ? (_isCarryover ? '繰越を編集' : '付与を編集') : '付与を追加';
    final dateLabel = _isCarryover ? '繰越日' : '付与日';
    final daysLabel = _isCarryover ? '繰越日数' : '付与日数';
    final dateHelper = _isCarryover
        ? '有休が繰越された日を選択してください'
        : '有休が付与された日を選択してください';

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainer,
      appBar: buildFrostedAppBar(context: context, title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DateField(
                  label: dateLabel,
                  value: _formatDateWithWeekday(_grantDate),
                  onTap: _selectGrantDate,
                  helperText: dateHelper,
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text(daysLabel, style: theme.textTheme.labelLarge),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        initialValue: selectedWholeDays,
                        // 展開後のメニューを入力欄より明るくして区別する。
                        dropdownColor: theme.colorScheme.menuSurface,
                        borderRadius: BorderRadius.circular(AppRadius.standard),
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
                          (i) => DropdownMenuItem(value: i, child: Text('$i日')),
                        ),
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() {
                            final nextDays = value + (hasHalf ? 0.5 : 0.0);
                            _grantedDays = nextDays <= 0 ? 0.5 : nextDays;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Column(
                      children: [
                        const Text('半日'),
                        Switch(
                          value: hasHalf,
                          onChanged: (value) {
                            setState(() {
                              final whole = _grantedDays.floor();
                              final nextDays = whole + (value ? 0.5 : 0.0);
                              _grantedDays = nextDays <= 0 ? 0.5 : nextDays;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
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
            onPressed: _isSaving ? null : _saveGrant,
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
