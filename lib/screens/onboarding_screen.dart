import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../styles.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:uuid/uuid.dart';

import 'onboarding/pages/current_status_page.dart';
import 'onboarding/pages/onboarding_start_page.dart';
import 'onboarding/pages/yearly_grant_page.dart';
import '../database.dart';
import '../daos/time_bank_dao.dart';
import '../providers/database_providers.dart';
import '../utils/hour_carryover_balance_calculator.dart';
import '../widgets/progress_dots.dart';
import 'home_screen.dart';

class OnboardingScreen extends HookConsumerWidget {
  const OnboardingScreen({super.key});
  // grants.grant_kind の値を集約する。
  static const _regularGrantKind = 'regular';
  static const _carryoverGrantKind = 'carryover';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final db = ref.watch(appDatabaseProvider);
    // 入力状態をフックで管理する。
    final isHalfDay = useState(false);
    final isTimeUnitEnabled = useState(false);
    // 残日数の入力値に合わせて表示例を更新する。
    final remainingDays = useState('1');
    final currentPage = useState(0);
    const totalPages = 3;
    final pageController = usePageController();
    final formKey = useMemoized(() => GlobalKey<FormBuilderState>());
    final now = DateTime.now();
    // 今年度は直前の10月1日を基準日として扱う。
    final currentGrantBaseYear = now.month >= 10 ? now.year : now.year - 1;
    final currentGrantDate = useState<DateTime>(
      DateTime(currentGrantBaseYear, 10, 1),
    );
    // 付与日数の入力値をページ間で参照できるようにする。
    final currentGrantDays = useState(11);
    final isLastPage = currentPage.value == totalPages - 1;

    return Scaffold(
      // 1ページ目はグラデーションを使うため透明、それ以外はsurfaceContainerにする。
      backgroundColor: currentPage.value == 0
          ? theme.colorScheme.surface
          : theme.colorScheme.surfaceContainer,
      appBar: currentPage.value == 0
          ? null
          : AppBar(
              leading: IconButton(
                // AppBarの戻るアイコンで前のページに戻す。
                icon: const FaIcon(FontAwesomeIcons.arrowLeft),
                onPressed: () {
                  pageController.previousPage(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                  );
                },
              ),
              title: Text(
                _buildAppBarTitle(currentPage.value),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              // 画面の背景色と同じにする。
              backgroundColor: theme.colorScheme.surfaceContainer,
            ),
      body: GestureDetector(
        // フォーム外タップでフォーカスを外してキーボードを閉じる。
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.translucent,
        child: currentPage.value == 0
            ? Stack(
                // 背景とフォームを常に画面全体に広げる。
                fit: StackFit.expand,
                children: [
                  // ホームと同じSVG背景をオンボーディングトップでも使う。
                  Positioned.fill(
                    child: SvgPicture.asset(
                      'assets/liquid-cheese.svg',
                      // 比率を維持して全画面を覆う。
                      fit: BoxFit.cover,
                      alignment: Alignment.bottomCenter,
                    ),
                  ),
                  _buildFormBody(
                    context: context,
                    formKey: formKey,
                    pageController: pageController,
                    currentPage: currentPage,
                    isHalfDay: isHalfDay,
                    isTimeUnitEnabled: isTimeUnitEnabled,
                    remainingDays: remainingDays,
                    currentGrantDate: currentGrantDate,
                    currentGrantDays: currentGrantDays,
                  ),
                ],
              )
            : SafeArea(
                child: _buildFormBody(
                  context: context,
                  formKey: formKey,
                  pageController: pageController,
                  currentPage: currentPage,
                  isHalfDay: isHalfDay,
                  isTimeUnitEnabled: isTimeUnitEnabled,
                  remainingDays: remainingDays,
                  currentGrantDate: currentGrantDate,
                  currentGrantDays: currentGrantDays,
                ),
              ),
      ),
      bottomNavigationBar: currentPage.value == 0
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Row(
                  children: [
                    // 進捗の左側マージンを倍にする。
                    Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: ProgressDots(
                        // 1ページ目を除いた進捗にする。
                        currentIndex: currentPage.value - 1,
                        total: totalPages - 1,
                      ),
                    ),
                    const Spacer(),
                    // 「次へ」は右下の大きいプライマリーボタンにする。
                    SizedBox(
                      // 画面幅の半分に揃える。
                      width: MediaQuery.sizeOf(context).width * 0.5,
                      child: FilledButton(
                        onPressed: () async {
                          if (isLastPage) {
                            // オンボーディング終了時のみ保存する。
                            final saved = await _saveOnboardingState(
                              context: context,
                              db: db,
                              formKey: formKey,
                              isHalfDay: isHalfDay,
                              isTimeUnitEnabled: isTimeUnitEnabled,
                              remainingDays: remainingDays,
                              currentGrantDate: currentGrantDate,
                              currentGrantDays: currentGrantDays,
                            );
                            if (!saved) {
                              return;
                            }
                            // オンボーディング完了後にホームへ遷移する。
                            if (!context.mounted) {
                              return;
                            }
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) => const HomeScreen(),
                              ),
                            );
                            return;
                          }
                          pageController.nextPage(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeOut,
                          );
                        },
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 18,
                          ),
                        ),
                        // アイコンをラベルの右側に配置する。
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              isLastPage ? 'はじめる' : '次へ',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            FaIcon(
                              isLastPage
                                  ? FontAwesomeIcons.check
                                  : FontAwesomeIcons.arrowRight,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  String _buildAppBarTitle(int pageIndex) {
    // ページ内容に合わせてタイトルを切り替える。
    switch (pageIndex) {
      case 0:
        return '';
      case 1:
        return '付与日と日数を教えてください';
      case 2:
        return '現在の残日数を教えてください';
      default:
        return 'オンボーディング';
    }
  }

  Widget _buildFormBody({
    required BuildContext context,
    required GlobalKey<FormBuilderState> formKey,
    required PageController pageController,
    required ValueNotifier<int> currentPage,
    required ValueNotifier<bool> isHalfDay,
    required ValueNotifier<bool> isTimeUnitEnabled,
    required ValueNotifier<String> remainingDays,
    required ValueNotifier<DateTime> currentGrantDate,
    required ValueNotifier<int> currentGrantDays,
  }) {
    // 1ページ目のみセーフエリアを外せるように共通の本体を切り出す。
    return FormBuilder(
      key: formKey,
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: PageView(
              controller: pageController,
              // スクロール操作でページ移動できないようにする。
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                currentPage.value = index;
              },
              children: [
                OnboardingStartPage(
                  onFirstTime: () {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOut,
                    );
                  },
                ),
                YearlyGrantPage(
                  currentGrantDate: currentGrantDate,
                  currentGrantDays: currentGrantDays,
                ),
                CurrentStatusPage(
                  isHalfDay: isHalfDay,
                  isTimeUnitEnabled: isTimeUnitEnabled,
                  remainingDays: remainingDays,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> _saveOnboardingState({
    required BuildContext context,
    required AppDatabase db,
    required GlobalKey<FormBuilderState> formKey,
    required ValueNotifier<bool> isHalfDay,
    required ValueNotifier<bool> isTimeUnitEnabled,
    required ValueNotifier<String> remainingDays,
    required ValueNotifier<DateTime> currentGrantDate,
    required ValueNotifier<int> currentGrantDays,
  }) async {
    // 次へ押下時に入力内容を保存する。
    final state = formKey.currentState;
    if (state == null) {
      return false;
    }
    state.save();
    final values = state.value;
    final remainingValue = values['remaining_days'] as int? ?? 0;
    remainingDays.value = remainingValue.toString();
    final timeUnitEnabled = values['use_time_unit'] as bool? ?? false;
    final remainingHours = values['remaining_hours'] as int? ?? 0;
    final currentDays =
        values['current_grant_days'] as int? ?? currentGrantDays.value;
    currentGrantDays.value = currentDays;
    // 半日分を含めて残日数を算出する。
    final totalRemaining = remainingValue + (isHalfDay.value ? 0.5 : 0.0);
    // 今年度を超える残日数は前年度繰越として自動計算する。
    final carryoverDays = (totalRemaining - currentDays).clamp(
      0.0,
      totalRemaining,
    );
    // 初期使用量は、今年度分から差し引ける分のみを記録する。
    final usedDays = (currentDays - totalRemaining).clamp(
      0.0,
      currentDays.toDouble(),
    );

    await db.transaction(() async {
      // 今年度の付与ロットを保存する。
      await _upsertGrantByDate(
        db,
        grantDate: currentGrantDate.value,
        grantedDays: currentDays.toDouble(),
        grantKind: _regularGrantKind,
      );
      // 残日数が今年度分を超える場合のみ繰越ロットを保存する。
      if (carryoverDays > 0) {
        await _upsertGrantByDate(
          db,
          grantDate: currentGrantDate.value,
          grantedDays: carryoverDays,
          grantKind: _carryoverGrantKind,
        );
      }
      // 使用済み日数をusagesに保存する（日付をずらして複数レコード）。
      if (usedDays > 0) {
        await _insertInitialUsages(db, usedDays);
      }
      // 時間単位年休の状態を保存する。
      await db.timeBankDao.upsertTimeBank(
        TimeBankCompanion(
          id: drift.Value(TimeBankDao.singletonId),
          enabled: drift.Value(timeUnitEnabled),
          remainingHours: drift.Value(timeUnitEnabled ? remainingHours : 0),
        ),
      );
      // 時間繰越がある場合は履歴イベントとして保存する。
      if (timeUnitEnabled && remainingHours > 0) {
        await _upsertHourCarryoverByDate(
          db,
          date: currentGrantDate.value,
          hours: remainingHours,
        );
      } else {
        // オンボーディング再実行時に不要なイベントを残さない。
        await db.hourCarryoverEventsDao.deleteEventByDate(currentGrantDate.value);
      }
    });
    return true;
  }

  Future<void> _upsertGrantByDate(
    AppDatabase db, {
    required DateTime grantDate,
    required double grantedDays,
    required String grantKind,
  }) async {
    // 付与日+種別が一致するロットがあれば更新、なければ追加する。
    final existing = (await db.grantsDao.getAllGrants())
        .where(
          (grant) =>
              _isSameDay(grant.grantDate, grantDate) &&
              grant.grantKind == grantKind,
        )
        .toList();
    final expireDate = _expireDate(grantDate, grantKind);
    if (existing.isNotEmpty) {
      final target = existing.first;
      await db.grantsDao.updateGrant(
        GrantsCompanion(
          id: drift.Value(target.id),
          grantDate: drift.Value(grantDate),
          grantedDays: drift.Value(grantedDays),
          expireDate: drift.Value(expireDate),
          grantKind: drift.Value(grantKind),
        ),
      );
      return;
    }
    await db.grantsDao.insertGrant(
      GrantsCompanion.insert(
        id: _newGrantId(),
        grantDate: grantDate,
        grantedDays: grantedDays,
        expireDate: expireDate,
        grantKind: drift.Value(grantKind),
      ),
    );
  }

  DateTime _expireDate(DateTime grantDate, String grantKind) {
    // 繰越は1年、通常付与は2年後の同日を失効日にする。
    final expireYears = grantKind == _carryoverGrantKind ? 1 : 2;
    return DateTime(grantDate.year + expireYears, grantDate.month, grantDate.day);
  }

  bool _isSameDay(DateTime a, DateTime b) {
    // 日付のみ一致するかを判定する。
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  String _newGrantId() {
    // UUIDでIDを生成する。
    return const Uuid().v4();
  }

  Future<void> _upsertHourCarryoverByDate(
    AppDatabase db, {
    required DateTime date,
    required int hours,
  }) async {
    final expireDate = HourCarryoverBalanceCalculator.calculateExpireDate(date);
    // 同日の時間繰越イベントがあれば更新、なければ追加する。
    final existing = await db.hourCarryoverEventsDao.getEventByDate(date);
    if (existing != null) {
      await db.hourCarryoverEventsDao.updateEvent(
        HourCarryoverEventsCompanion(
          id: drift.Value(existing.id),
          date: drift.Value(date),
          expireDate: drift.Value(expireDate),
          hours: drift.Value(hours),
          createdAt: drift.Value(existing.createdAt),
          updatedAt: drift.Value(DateTime.now()),
        ),
      );
      return;
    }
    await db.hourCarryoverEventsDao.insertEvent(
      HourCarryoverEventsCompanion.insert(
        id: const Uuid().v4(),
        date: date,
        expireDate: drift.Value(expireDate),
        hours: hours,
      ),
    );
  }

  Future<void> _insertInitialUsages(AppDatabase db, double usedDays) async {
    // 使用済み日数を日付をずらして複数のusageレコードとして保存する。
    // オンボーディング日から過去に遡って日付を割り当てる。
    final today = DateTime.now();
    var remaining = usedDays;
    // usages.date はUNIQUEのため、既存履歴と重複しない日付を選ぶ。
    final usedDateKeys = (await db.usagesDao.getAllUsages())
        .map((usage) => _dateKey(usage.date))
        .toSet();
    var candidateDate = DateTime(today.year, today.month, today.day);

    while (remaining > 0) {
      while (usedDateKeys.contains(_dateKey(candidateDate))) {
        candidateDate = candidateDate.subtract(const Duration(days: 1));
      }
      final amount = remaining >= 1.0 ? 1.0 : 0.5;
      await db.usagesDao.upsertUsage(
        UsagesCompanion.insert(
          id: const Uuid().v4(),
          date: candidateDate,
          type: 'day',
          amountDay: drift.Value(amount),
          isInitial: const drift.Value(true),
        ),
      );
      usedDateKeys.add(_dateKey(candidateDate));
      remaining -= amount;
      candidateDate = candidateDate.subtract(const Duration(days: 1));
    }
  }

  String _dateKey(DateTime date) {
    // 日付のみの一致判定に使うキー。
    return '${date.year}-${date.month}-${date.day}';
  }
}
