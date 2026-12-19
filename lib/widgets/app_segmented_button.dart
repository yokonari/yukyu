import 'package:flutter/material.dart';

// 外観設定と同じスタイルのセグメントボタンを全画面へ提供する。
class AppSegmentedButton<T> extends StatelessWidget {
  const AppSegmentedButton({
    super.key,
    required this.segments,
    required this.selected,
    required this.onSelectionChanged,
  });

  final List<ButtonSegment<T>> segments;
  final Set<T> selected;
  final ValueChanged<Set<T>>? onSelectionChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<T>(
        segments: segments,
        selected: selected,
        showSelectedIcon: false,
        // 選択中だけ背景色を付け、未選択項目は透明に統一する。
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            return states.contains(WidgetState.selected)
                ? theme.colorScheme.primaryContainer
                : Colors.transparent;
          }),
        ),
        onSelectionChanged: onSelectionChanged,
      ),
    );
  }
}
