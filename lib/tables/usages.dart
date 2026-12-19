import 'package:drift/drift.dart';

// 取得履歴（日 or 時間）を保持するテーブル。
class Usages extends Table {
  TextColumn get id => text()(); // UUID
  DateTimeColumn get date => dateTime()(); // UNIQUE（同日1件）

  // 'day' or 'hour'
  TextColumn get type => text()();

  // day: 0.5 or 1.0
  RealColumn get amountDay => real().nullable()();

  // hour: 1+
  IntColumn get amountHour => integer().nullable()();

  TextColumn get memo => text().nullable()();

  // オンボーディング時の初期設定フラグ（履歴に表示しない）
  BoolColumn get isInitial => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'UNIQUE(date)',
    "CHECK (type IN ('day','hour'))",
    '''
        CHECK (
          (type = 'day'
            AND amount_day IS NOT NULL
            AND amount_hour IS NULL
            AND (amount_day = 0.5 OR amount_day = 1.0)
          )
          OR
          (type = 'hour'
            AND amount_hour IS NOT NULL
            AND amount_day IS NULL
            AND amount_hour >= 1
          )
        )
        ''',
  ];

  List<Index> get indexes => [
    Index('idx_usages_date', 'date'),
    Index('idx_usages_type', 'type'),
  ];
}
