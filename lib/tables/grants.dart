import 'package:drift/drift.dart';

// 付与ロット（日単位）のテーブル。
class Grants extends Table {
  TextColumn get id => text()(); // UUID
  DateTimeColumn get grantDate => dateTime()(); // 付与日
  RealColumn get grantedDays => real()(); // 0.5刻み
  DateTimeColumn get expireDate => dateTime()(); // regular: +2 years / carryover: +1 year
  // regular: 通常付与 / carryover: 前年度繰越
  TextColumn get grantKind =>
      text().withDefault(const Constant('regular'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'CHECK (granted_days > 0)',
    'CHECK (ABS(granted_days * 2 - ROUND(granted_days * 2)) < 0.000001)',
    "CHECK (grant_kind IN ('regular','carryover'))",
  ];

  List<Index> get indexes => [
    Index('idx_grants_expire_date', 'expire_date'),
    Index('idx_grants_grant_date', 'grant_date'),
  ];
}
