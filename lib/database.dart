import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/grants_dao.dart';
import 'daos/hour_carryover_events_dao.dart';
import 'daos/settings_dao.dart';
import 'daos/time_bank_dao.dart';
import 'daos/usages_dao.dart';
import 'tables/grants.dart';
import 'tables/hour_carryover_events.dart';
import 'tables/settings.dart';
import 'tables/time_bank.dart';
import 'tables/usages.dart';

part 'database.g.dart';

// アプリ内DBのルート定義。
// テーブルとDAOをまとめて登録する。
@DriftDatabase(
  tables: [Grants, Usages, TimeBank, Settings, HourCarryoverEvents],
  daos: [
    GrantsDao,
    UsagesDao,
    TimeBankDao,
    SettingsDao,
    HourCarryoverEventsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  // テスト時にインメモリDBなど任意の接続を利用する。
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 7;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          // usagesテーブルにis_initial列を追加
          await customStatement(
            'ALTER TABLE usages ADD COLUMN is_initial INTEGER NOT NULL DEFAULT 0',
          );
        }
        if (from < 3) {
          // grantsテーブルに付与種別を追加（通常付与/繰越）
          await customStatement(
            "ALTER TABLE grants ADD COLUMN grant_kind TEXT NOT NULL DEFAULT 'regular'",
          );
        }
        if (from < 4) {
          // 時間繰越イベント履歴を保存するテーブルを追加
          await m.createTable(hourCarryoverEvents);
        }
        if (from < 5) {
          // 所定労働日数の列を削除する。
          await m.alterTable(TableMigration(settings));
        }
        if (from < 6) {
          // 時間繰越イベントに失効日(繰越日の1年後)を追加する。
          await m.addColumn(
            hourCarryoverEvents,
            hourCarryoverEvents.expireDate,
          );
          final rows = await customSelect(
            'SELECT id, date FROM hour_carryover_events',
          ).get();
          for (final row in rows) {
            final id = row.read<String>('id');
            final date = row.read<DateTime>('date');
            final expireDate = DateTime(date.year + 1, date.month, date.day);
            await (update(
              hourCarryoverEvents,
            )..where((t) => t.id.equals(id))).write(
              HourCarryoverEventsCompanion(expireDate: Value(expireDate)),
            );
          }
        }
        if (from < 7) {
          // 既存の繰越日数ロットは失効日を「付与日+1年」に補正する。
          final rows = await customSelect(
            "SELECT id, grant_date FROM grants WHERE grant_kind = 'carryover'",
          ).get();
          for (final row in rows) {
            final id = row.read<String>('id');
            final grantDate = row.read<DateTime>('grant_date');
            final expireDate = DateTime(
              grantDate.year + 1,
              grantDate.month,
              grantDate.day,
            );
            await (update(grants)..where((t) => t.id.equals(id))).write(
              GrantsCompanion(expireDate: Value(expireDate)),
            );
          }
        }
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'yukyu.sqlite')); // DBファイルパス
    return NativeDatabase.createInBackground(file);
  });
}
