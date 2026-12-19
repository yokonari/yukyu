import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yukyu/database.dart';
import 'package:yukyu/usecases/time_bank_usage_usecase.dart';
import 'package:yukyu/utils/linked_leave_balance_calculator.dart';

void main() {
  late AppDatabase db;
  late TimeBankUsageUseCase useCase;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    useCase = TimeBankUsageUseCase(db);
    await db.timeBankDao.insertTimeBank(
      const TimeBankCompanion(
        id: Value(1),
        enabled: Value(true),
        remainingHours: Value(5),
      ),
    );
    await db.grantsDao.insertGrant(
      GrantsCompanion.insert(
        id: 'grant-1',
        grantDate: DateTime(2026, 8, 1),
        grantedDays: 1,
        expireDate: DateTime(2027, 8, 1),
      ),
    );
    await db.hourCarryoverEventsDao.insertEvent(
      HourCarryoverEventsCompanion.insert(
        id: 'event-1',
        date: DateTime(2026, 8, 1),
        expireDate: Value(DateTime(2027, 8, 1)),
        hours: 5,
      ),
    );
  });

  tearDown(() => db.close());

  test('時間休を登録すると残時間を減算する', () async {
    await useCase.upsertUsageWithTimeBank(
      UsagesCompanion.insert(
        id: 'usage-1',
        date: DateTime(2026, 8, 29),
        type: 'hour',
        amountDay: const Value(null),
        amountHour: const Value(2),
      ),
    );

    final timeBank = await db.timeBankDao.getTimeBank();
    final usage = await db.usagesDao.getUsageById('usage-1');
    expect(timeBank!.remainingHours, 3);
    expect(usage!.amountHour, 2);
  });

  test('時間休の日付と時間数を編集すると変更前の時間を戻して再計算する', () async {
    await useCase.upsertUsageWithTimeBank(
      UsagesCompanion.insert(
        id: 'usage-1',
        date: DateTime(2026, 8, 29),
        type: 'hour',
        amountDay: const Value(null),
        amountHour: const Value(2),
      ),
    );

    await useCase.upsertUsageWithTimeBank(
      UsagesCompanion(
        id: const Value('usage-1'),
        date: Value(DateTime(2026, 8, 30)),
        type: const Value('hour'),
        amountDay: const Value(null),
        amountHour: const Value(4),
      ),
    );

    final timeBank = await db.timeBankDao.getTimeBank();
    final usage = await db.usagesDao.getUsageById('usage-1');
    expect(timeBank!.remainingHours, 1);
    expect(usage!.date, DateTime(2026, 8, 30));
    expect(usage.amountHour, 4);
  });

  test('時間休を日単位へ変更すると時間残高を戻す', () async {
    await useCase.upsertUsageWithTimeBank(
      UsagesCompanion.insert(
        id: 'usage-1',
        date: DateTime(2026, 8, 29),
        type: 'hour',
        amountDay: const Value(null),
        amountHour: const Value(2),
      ),
    );

    await useCase.upsertUsageWithTimeBank(
      UsagesCompanion(
        id: const Value('usage-1'),
        date: Value(DateTime(2026, 8, 29)),
        type: const Value('day'),
        amountDay: const Value(0.5),
        amountHour: const Value(null),
      ),
    );

    final timeBank = await db.timeBankDao.getTimeBank();
    final usage = await db.usagesDao.getUsageById('usage-1');
    expect(timeBank!.remainingHours, 5);
    expect(usage!.type, 'day');
    expect(usage.amountDay, 0.5);
  });

  test('残時間がなくても1日を8時間へ振り替えて時間休を取得できる', () async {
    await db.hourCarryoverEventsDao.deleteAllEvents();
    await db.timeBankDao.upsertTimeBank(
      const TimeBankCompanion(
        id: Value(1),
        enabled: Value(true),
        remainingHours: Value(0),
      ),
    );

    await useCase.upsertUsageWithTimeBank(
      UsagesCompanion.insert(
        id: 'usage-1',
        date: DateTime(2026, 8, 29),
        type: 'hour',
        amountDay: const Value(null),
        amountHour: const Value(3),
      ),
    );

    var timeBank = await db.timeBankDao.getTimeBank();
    var balance = LinkedLeaveBalanceCalculator.calculate(
      now: DateTime(2026, 8, 29),
      grants: await db.grantsDao.getAllGrants(),
      usages: await db.usagesDao.getAllUsages(),
      events: await db.hourCarryoverEventsDao.getAllEvents(),
    );
    expect(timeBank!.remainingHours, 5);
    expect(balance.remainingDays, 0);
    expect(balance.remainingHours, 5);

    await useCase.deleteUsageWithTimeBankById('usage-1');

    timeBank = await db.timeBankDao.getTimeBank();
    balance = LinkedLeaveBalanceCalculator.calculate(
      now: DateTime(2026, 8, 29),
      grants: await db.grantsDao.getAllGrants(),
      usages: await db.usagesDao.getAllUsages(),
      events: await db.hourCarryoverEventsDao.getAllEvents(),
    );
    expect(timeBank!.remainingHours, 0);
    expect(balance.remainingDays, 1);
  });

  test('振り替えられる残日数を超える時間休は保存しない', () async {
    await db.hourCarryoverEventsDao.deleteAllEvents();
    await useCase.upsertUsageWithTimeBank(
      UsagesCompanion.insert(
        id: 'usage-1',
        date: DateTime(2026, 8, 29),
        type: 'hour',
        amountDay: const Value(null),
        amountHour: const Value(8),
      ),
    );

    await expectLater(
      useCase.upsertUsageWithTimeBank(
        UsagesCompanion.insert(
          id: 'usage-2',
          date: DateTime(2026, 8, 30),
          type: 'hour',
          amountDay: const Value(null),
          amountHour: const Value(1),
        ),
      ),
      throwsStateError,
    );

    expect(await db.usagesDao.getUsageById('usage-2'), equals(null));
    expect((await db.timeBankDao.getTimeBank())!.remainingHours, 0);
  });
}
