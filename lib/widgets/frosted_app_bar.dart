import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles.dart';

AppBar buildFrostedAppBar({
  required BuildContext context,
  required Widget title,
  List<Widget>? actions,
  Color? overlayColor,
  Color? foregroundColor,
  bool enabled = true,
}) {
  final theme = Theme.of(context);
  // 背景色変更とは独立して、文字色とアイコン色は固定で扱う。
  final resolvedForeground =
      foregroundColor ??
      theme.appBarTheme.foregroundColor ??
      theme.colorScheme.onSurface;
  return AppBar(
    // 戻るボタンはFont Awesomeの左矢印で統一する。
    leading: Navigator.of(context).canPop()
        ? IconButton(
            icon: const FaIcon(FontAwesomeIcons.arrowLeft),
            onPressed: () => Navigator.of(context).maybePop(),
          )
        : null,
    title: title,
    actions: actions,
    foregroundColor: resolvedForeground,
    iconTheme: IconThemeData(color: resolvedForeground),
    actionsIconTheme: IconThemeData(color: resolvedForeground),
    // 背景色は透過し、すりガラス表現はflexibleSpace側で行う。
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    flexibleSpace: ClipRect(
      child: BackdropFilter(
        // 非表示時はブラーを止めて見た目の差分だけを切り替える。
        filter: ui.ImageFilter.blur(
          sigmaX: enabled ? 10 : 0,
          sigmaY: enabled ? 10 : 0,
        ),
        child: AnimatedContainer(
          duration: AppDuration.normal,
          color: enabled
              ? (overlayColor ??
                    // ヘッダーは画面背景と同じ不透明色にする。
                    theme.colorScheme.backgroundSurface)
              : Colors.transparent,
        ),
      ),
    ),
  );
}
