import 'package:drift/drift.dart';

// 時間単位年休の残時間を保持するテーブル。
class TimeBank extends Table {
  IntColumn get id => integer()(); // 常に 1

  BoolColumn get enabled => boolean().withDefault(const Constant(false))();
  IntColumn get remainingHours => integer().withDefault(const Constant(0))();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'CHECK (id = 1)',
        'CHECK (remaining_hours >= 0)',
      ];
}
