import 'package:drift/drift.dart';

// 純設定のみを保持するテーブル。
class Settings extends Table {
  IntColumn get id => integer()(); // 常に 1

  // 通知
  BoolColumn get notifyEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get notifyAt =>
      text().withDefault(const Constant('09:00'))(); // "HH:mm"
  TextColumn get notifyOffsetsJson =>
      text().withDefault(const Constant('[30,7]'))();

  // バッジ
  BoolColumn get badgeEnabled => boolean().withDefault(const Constant(true))();

  // 外観（有料プランのみUI解放）
  TextColumn get themeMode =>
      text().withDefault(const Constant('light'))(); // light/dark/system

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
        'CHECK (id = 1)',
        "CHECK (theme_mode IN ('light','dark','system'))",
      ];
}
