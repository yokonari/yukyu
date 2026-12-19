import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../styles.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../../widgets/date_field.dart';
import '../../../widgets/section_card.dart';

class YearlyGrantPage extends StatelessWidget {
  const YearlyGrantPage({
    super.key,
    required this.currentGrantDate,
    required this.currentGrantDays,
  });

  final ValueNotifier<DateTime> currentGrantDate;
  final ValueNotifier<int> currentGrantDays;

  @override
  Widget build(BuildContext context) {
    // 2ページ目の付与情報入力をまとめる。
    final theme = Theme.of(context);
    final currentGrantLabel = _formatDate(currentGrantDate.value);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
      children: [
        // 2ページ目以降で後から変更できる旨を伝える。
        Text('あとで変更できます', style: theme.textTheme.bodySmall),
        const SizedBox(height: AppSpacing.sm),
        SectionCard(
          title: '今年度',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DateField(
                label: '付与日',
                helperText: '※ 現在すでに付与されている有休のみを入力してください',
                value: currentGrantLabel,
                onTap: () {
                  _showWheelDatePicker(
                    context,
                    initialDate: currentGrantDate.value,
                    onChanged: (value) {
                      currentGrantDate.value = value;
                    },
                  );
                },
              ),
              const SizedBox(height: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ラベルをフォームの上に表示する。
                  Text('付与日数', style: theme.textTheme.labelLarge),
                  const SizedBox(height: AppSpacing.sm),
                  FormBuilderDropdown<int>(
                    name: 'current_grant_days',
                    // 展開後のメニューを入力欄より明るくして区別する。
                    dropdownColor: theme.colorScheme.menuSurface,
                    // 1〜30日の範囲で選択できるようにする。
                    initialValue: currentGrantDays.value,
                    // 選択に合わせて表示条件を更新する。
                    onChanged: (value) {
                      // 今年度付与日数の選択値を保持する。
                      currentGrantDays.value = value ?? 0;
                    },
                    // ドロップダウンのリストを角丸にする。
                    borderRadius: BorderRadius.circular(AppRadius.standard),
                    items: List.generate(
                      30,
                      (index) => DropdownMenuItem(
                        value: index + 1,
                        child: Text('${index + 1}日'),
                      ),
                    ),
                    decoration: InputDecoration(
                      // 入力フォームの角丸を大きくする。
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(AppRadius.pill),
                        ),
                      ),
                      // 通常時の枠線色を統一する。
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(AppRadius.pill),
                        ),
                        borderSide: BorderSide(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                      // フォーカス時の枠線色を統一する。
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(AppRadius.pill),
                        ),
                        borderSide: BorderSide(
                          color: theme.colorScheme.primary,
                          width: 2,
                        ),
                      ),
                      // 入力フォーム内の背景色にsurfaceを使う。
                      filled: true,
                      fillColor: theme.colorScheme.raisedSurface,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        // 前年度繰越は残日数との差分から自動計算する。
        Text('前年度繰越は残日数の入力後に自動で計算されます。', style: theme.textTheme.bodySmall),
      ],
    );
  }

  String _formatDate(DateTime date) {
    // 日付表示をyyyy年m月d日形式に統一する。
    final year = date.year.toString().padLeft(4, '0');
    return '$year年${date.month}月${date.day}日';
  }

  Future<void> _showWheelDatePicker(
    BuildContext context, {
    required DateTime initialDate,
    required ValueChanged<DateTime> onChanged,
  }) {
    // ホイール式のDatePickerをボトムシートで表示する。
    final theme = Theme.of(context);
    return showModalBottomSheet<void>(
      context: context,
      // 前面に開く選択面として画面背景との明度差を付ける。
      backgroundColor: theme.colorScheme.menuSurface,
      builder: (context) {
        return SizedBox(
          height: 260,
          child: SafeArea(
            top: false,
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.date,
              // 今日以降は選択できないようにする。
              maximumDate: DateTime.now(),
              initialDateTime: initialDate,
              onDateTimeChanged: onChanged,
            ),
          ),
        );
      },
    );
  }
}
