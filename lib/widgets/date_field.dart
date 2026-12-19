import 'package:flutter/material.dart';

import '../styles.dart';

class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.helperText,
  });

  final String label;
  final String value;
  final VoidCallback onTap;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    // DatePicker呼び出し用の簡易入力行。
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ラベルをフォームの上に表示する。
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        if (helperText != null && helperText!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          // 付与日入力の補足を表示する。
          Text(helperText!, style: Theme.of(context).textTheme.bodySmall),
        ],
        const SizedBox(height: AppSpacing.sm),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: InputDecorator(
            decoration: InputDecoration(
              // 入力フォームの角丸を大きくする。
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(AppRadius.pill)),
              ),
              // 通常時の枠線色を統一する。
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(AppRadius.pill)),
                borderSide: BorderSide(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              // フォーカス時の枠線色を統一する。
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(AppRadius.pill)),
                borderSide: BorderSide(
                  color: Theme.of(context).colorScheme.primary,
                  width: 2,
                ),
              ),
              // 入力フォーム内の背景色にsurfaceを使う。
              filled: true,
              fillColor: Theme.of(context).colorScheme.raisedSurface,
            ),
            // 入力フォームと同じ文字サイズに揃える。
            child: Text(value, style: Theme.of(context).textTheme.bodyLarge),
          ),
        ),
      ],
    );
  }
}
