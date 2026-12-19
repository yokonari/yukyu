import 'package:flutter/material.dart';

import '../styles.dart';

// 選択式フォームの見た目とラベル表示を画面間で統一する。
class SelectionField<T> extends StatelessWidget {
  const SelectionField({
    super.key,
    this.label,
    required this.initialValue,
    required this.items,
    required this.onChanged,
  });

  final String? label;
  final T? initialValue;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dropdown = DropdownButtonFormField<T>(
      initialValue: initialValue,
      // 展開後のメニューを入力欄より明るくして区別する。
      dropdownColor: theme.colorScheme.menuSurface,
      borderRadius: BorderRadius.circular(AppRadius.standard),
      decoration: InputDecoration(
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.pill)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.pill)),
          borderSide: BorderSide(color: theme.colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(AppRadius.pill)),
          borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
        ),
        filled: true,
        fillColor: theme.colorScheme.raisedSurface,
      ),
      items: items,
      onChanged: onChanged,
    );

    if (label == null || label!.isEmpty) {
      return dropdown;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label!, style: theme.textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        dropdown,
      ],
    );
  }
}
