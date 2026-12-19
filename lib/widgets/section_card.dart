import 'package:flutter/material.dart';

import '../styles.dart';

class SectionCard extends StatelessWidget {
  const SectionCard({super.key, this.title, this.padding, required this.child});

  final String? title;
  final EdgeInsets? padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // 情報単位ごとにカードで区切る。
    final hasTitle = (title ?? '').trim().isNotEmpty;
    return Card(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
      ),
      // ダーク時は画面背景より明るくし、カードが上にあることを示す。
      color: Theme.of(context).colorScheme.raisedSurface,
      elevation: 0,
      child: Padding(
        // カードごとに余白を調整できるようにする。
        padding: padding ?? const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasTitle) ...[
              Text(title!, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.md),
            ],
            child,
          ],
        ),
      ),
    );
  }
}
