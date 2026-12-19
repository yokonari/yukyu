import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../styles.dart';

class OnboardingStartPage extends StatelessWidget {
  const OnboardingStartPage({
    super.key,
    required this.onFirstTime,
  });

  final VoidCallback onFirstTime;

  @override
  Widget build(BuildContext context) {
    // 開始導線の選択肢をまとめて提示する。
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: ConstrainedBox(
          // 画面中央にまとまって見える幅に制限する。
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 画面中央にアイコンを配置する。
              Center(
                child: FaIcon(
                  FontAwesomeIcons.gift,
                  size: 96,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                '有休管理をはじめよう',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),
              // メッセージ下にボタン群をまとめる。
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // はじめて使う導線の背景を白にする。
                  FilledButton(
                    onPressed: onFirstTime,
                    style: FilledButton.styleFrom(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.surfaceContainer,
                      foregroundColor: theme.colorScheme.primary,
                      // ボタンの文字サイズを大きくする。
                      textStyle: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    child: const Text('はじめて使う'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
