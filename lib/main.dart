import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:yukyu/database.dart';
import 'package:yukyu/providers/database_providers.dart';
import 'package:yukyu/screens/root_screen.dart';
import 'package:yukyu/theme.dart';

void main() {
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(['LINE Seed JP'], license);
  });
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // テキストスタイルはtheme.dart側でLINE Seed JPへ統一する。
    final materialTheme = MaterialTheme(ThemeData.light().textTheme);
    final db = ref.watch(appDatabaseProvider);
    return StreamBuilder<Setting?>(
      stream: db.settingsDao.watchSettings(),
      builder: (context, snapshot) {
        // 設定行の作成前は従来どおりライトテーマで起動する。
        final themeMode = switch (snapshot.data?.themeMode) {
          'dark' => ThemeMode.dark,
          'system' => ThemeMode.system,
          _ => ThemeMode.light,
        };
        return MaterialApp(
          title: 'YUKYU',
          theme: materialTheme.light(),
          darkTheme: materialTheme.dark(),
          themeMode: themeMode,
          // 日付ピッカーを日本語表示にする。
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('ja', 'JP')],
          // 起動時の遷移判定はRootScreenに任せる。
          home: const RootScreen(),
        );
      },
    );
  }
}
