import 'package:drift/drift.dart';

import '../database.dart';
import '../tables/hour_carryover_events.dart';

part 'hour_carryover_events_dao.g.dart';

// 時間繰越イベントの操作を提供するDAO
@DriftAccessor(tables: [HourCarryoverEvents])
class HourCarryoverEventsDao extends DatabaseAccessor<AppDatabase>
    with _$HourCarryoverEventsDaoMixin {
  HourCarryoverEventsDao(super.db);

  // 全イベントを取得（日付昇順）
  Future<List<HourCarryoverEvent>> getAllEvents() {
    return (select(hourCarryoverEvents)
          ..orderBy([(t) => OrderingTerm.asc(t.date)]))
        .get();
  }

  // 日付でイベントを取得（同日1件）
  Future<HourCarryoverEvent?> getEventByDate(DateTime date) {
    return (select(hourCarryoverEvents)..where((t) => t.date.equals(date)))
        .getSingleOrNull();
  }

  // イベントを追加
  Future<int> insertEvent(HourCarryoverEventsCompanion event) {
    return into(hourCarryoverEvents).insert(event);
  }

  // イベントを上書き保存
  Future<int> upsertEvent(HourCarryoverEventsCompanion event) {
    return into(hourCarryoverEvents).insertOnConflictUpdate(event);
  }

  // イベントを更新
  Future<bool> updateEvent(HourCarryoverEventsCompanion event) {
    return update(hourCarryoverEvents).replace(event);
  }

  // イベントを削除
  Future<int> deleteEvent(String id) {
    return (delete(hourCarryoverEvents)..where((t) => t.id.equals(id))).go();
  }

  // 指定日イベントを削除
  Future<int> deleteEventByDate(DateTime date) {
    return (delete(hourCarryoverEvents)..where((t) => t.date.equals(date))).go();
  }

  // イベントの変更を監視
  Stream<List<HourCarryoverEvent>> watchAllEvents() {
    return (select(hourCarryoverEvents)
          ..orderBy([(t) => OrderingTerm.asc(t.date)]))
        .watch();
  }

  // 全てのイベントを削除
  Future<int> deleteAllEvents() {
    return delete(hourCarryoverEvents).go();
  }
}
