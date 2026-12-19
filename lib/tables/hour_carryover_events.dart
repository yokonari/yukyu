import 'package:drift/drift.dart';

// 時間繰越の履歴イベントを保持するテーブル。
class HourCarryoverEvents extends Table {
  TextColumn get id => text()(); // UUID
  DateTimeColumn get date => dateTime()(); // 繰越日
  DateTimeColumn get expireDate => dateTime().nullable()(); // 繰越日の1年後
  IntColumn get hours => integer()(); // 繰越時間（1以上）
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'UNIQUE(date)',
    'CHECK (hours > 0)',
  ];

  List<Index> get indexes => [
    Index('idx_hour_carryover_events_date', 'date'),
  ];
}
