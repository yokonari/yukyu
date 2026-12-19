import 'package:flutter/material.dart';

import '../../../styles.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../../widgets/app_segmented_button.dart';
import '../../../widgets/section_card.dart';

class CurrentStatusPage extends StatelessWidget {
  const CurrentStatusPage({
    super.key,
    required this.isHalfDay,
    required this.isTimeUnitEnabled,
    required this.remainingDays,
  });

  final ValueNotifier<bool> isHalfDay;
  final ValueNotifier<bool> isTimeUnitEnabled;
  final ValueNotifier<String> remainingDays;

  @override
  Widget build(BuildContext context) {
    // 1ページ目の入力内容をまとめて表示する。
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
      children: [
        // 2ページ目以降で後から変更できる旨を伝える。
        Text('あとで変更できます', style: theme.textTheme.bodySmall),
        const SizedBox(height: AppSpacing.sm),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ラベルをフォームの上に表示する。
                  Text('残日数', style: theme.textTheme.labelLarge),
                  const SizedBox(height: AppSpacing.sm),
                  FormBuilderDropdown<int>(
                    name: 'remaining_days',
                    // 展開後のメニューを入力欄より明るくして区別する。
                    dropdownColor: theme.colorScheme.menuSurface,
                    // 1〜上限定数日の範囲で選択できるようにする。
                    initialValue: 1,
                    // ドロップダウンのリストを角丸にする。
                    borderRadius: BorderRadius.circular(AppRadius.standard),
                    items: List.generate(
                      AppLimits.remainingDaysMax,
                      (index) => DropdownMenuItem(
                        value: index + 1,
                        child: Text('${index + 1}日'),
                      ),
                    ),
                    // 選択に合わせて表示例を更新する。
                    onChanged: (value) {
                      remainingDays.value = (value ?? 0).toString();
                    },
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
              const SizedBox(height: AppSpacing.md),
              AppSegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('半日なし')),
                  ButtonSegment(value: true, label: Text('半日あり')),
                ],
                selected: {isHalfDay.value},
                onSelectionChanged: (value) {
                  isHalfDay.value = value.first;
                },
              ),
              // 半日の扱いを明確にする補足文。
              const SizedBox(height: AppSpacing.sm),
              Text(
                '半日が残っている場合のみ「半日あり」を選択してください。',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        SectionCard(
          title: '',
          // 上の余白だけを小さくする。
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // フォーム値として時間単位年休の利用有無を保持する。
              SizedBox(
                // テキストフォームと同じ幅に揃える。
                width: double.infinity,
                child: FormBuilderSwitch(
                  name: 'use_time_unit',
                  title: const Text(
                    '時間単位年休を使用しますか？',
                    style: TextStyle(fontSize: 16),
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  initialValue: isTimeUnitEnabled.value,
                  onChanged: (value) {
                    isTimeUnitEnabled.value = value ?? false;
                  },
                ),
              ),
              // 時間単位制度の有無を明確にする補足文。
              Text(
                '1時間単位で休暇を取得できる制度がある場合のみONにしてください（1日＝8時間）。',
                style: theme.textTheme.bodySmall,
              ),
              if (isTimeUnitEnabled.value) ...[
                const SizedBox(height: AppSpacing.xl),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ラベルをフォームの上に表示する。
                    Text('現在の残時間', style: theme.textTheme.labelLarge),
                    const SizedBox(height: AppSpacing.sm),
                    FormBuilderDropdown<int>(
                      name: 'remaining_hours',
                      // 展開後のメニューを入力欄より明るくして区別する。
                      dropdownColor: theme.colorScheme.menuSurface,
                      // 0〜7時間の範囲で選択できるようにする。
                      initialValue: 0,
                      // ドロップダウンのリストを角丸にする。
                      borderRadius: BorderRadius.circular(AppRadius.standard),
                      items: List.generate(
                        8,
                        (index) => DropdownMenuItem(
                          value: index,
                          child: Text('$index時間'),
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
            ],
          ),
        ),
      ],
    );
  }
}
