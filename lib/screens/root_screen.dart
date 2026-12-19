import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/database_providers.dart';
import 'home_screen.dart';
import 'onboarding_screen.dart';

class RootScreen extends ConsumerWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 起動時に初期シードを走らせる。
    final seedAsync = ref.watch(databaseSeedRunnerProvider);

    return seedAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text('初期化エラー: $e')),
      ),
      data: (_) {
        final db = ref.watch(appDatabaseProvider);
        return FutureBuilder(
          future: db.grantsDao.getAllGrants(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            final grants = snapshot.data ?? const [];
            return grants.isEmpty
                ? const OnboardingScreen()
                : const HomeScreen();
          },
        );
      },
    );
  }
}
