import 'package:flutter/material.dart';

import '../styles.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class NumberField extends StatelessWidget {
  const NumberField({
    super.key,
    required this.label,
    required this.name,
    this.initialValue,
    this.validator,
    this.onChanged,
  });

  final String label;
  final String name;
  final String? initialValue;
  final String? Function(String?)? validator;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    // バリデーション対応の数値入力に統一する。
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ラベルをフォームの上に表示する。
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        FormBuilderTextField(
          name: name,
          // 0初期値を入れて入力ハードルを下げる。
          initialValue: initialValue,
          keyboardType: TextInputType.number,
          // 入力値を親に通知する。
          onChanged: onChanged,
          // 画面ごとのバリデーション方針を注入できるようにする。
          validator:
              validator ??
              FormBuilderValidators.compose([
                FormBuilderValidators.required(),
                FormBuilderValidators.numeric(),
                FormBuilderValidators.min(0),
              ]),
          decoration: InputDecoration(
            // 入力フォームの角丸を大きくする。
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(AppRadius.pill)),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            // 状態ごとの枠線色を明示してテーマの色を反映する。
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(AppRadius.pill)),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.outline,
              ),
            ),
            // フォーカス時の枠線色をprimaryで統一する。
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
        ),
      ],
    );
  }
}
