import 'dart:math';

import 'package:drift/drift.dart' as drift;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../database.dart';
import '../providers/database_providers.dart';
import '../utils/hour_carryover_balance_calculator.dart';
import '../utils/linked_leave_balance_calculator.dart';
import '../widgets/frosted_app_bar.dart';
import 'record_hour_carryover_screen.dart';
import 'record_grant_screen.dart';
import 'record_usage_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(appDatabaseProvider);
    final theme = Theme.of(context);
    // Hook呼び出しは必ずHookBuilder内に閉じる。
    return HookBuilder(
      builder: (context) {
        // スクロール位置を監視してAppBarの背景色切り替えに使う。
        final scrollController = useScrollController();
        useListenable(scrollController);
        final isScrolled =
            scrollController.hasClients && scrollController.offset > 0;
        return Scaffold(
          // ヒーロー背景をAppBarの背面まで広げ、引っ張り時の継ぎ目を目立たせない。
          extendBodyBehindAppBar: true,
          // 背面SVGを画面全体に見せるため、Scaffold背景は透過にする。
          backgroundColor: Colors.transparent,
          appBar: buildFrostedAppBar(
            context: context,
            title: const Text(''),
            // ホームだけはスクロール時にのみすりガラスを有効化する。
            enabled: isScrolled,
            // スクロール後も現在のテーマに合うヘッダー背景を保つ。
            overlayColor: theme.colorScheme.backgroundSurface,
            foregroundColor: theme.colorScheme.onSurface,
            actions: [
              IconButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                ),
                icon: const FaIcon(FontAwesomeIcons.gear),
                tooltip: '設定',
                color: theme.colorScheme.primary,
              ),
            ],
          ),
          body: Stack(
            // 背景とコンテンツを常に画面全体へ広げる。
            fit: StackFit.expand,
            children: [
              // ホーム画面全体の背面にSVGパターンを敷く。
              Positioned.fill(
                child: SvgPicture.asset(
                  // テーマに合う明度の背景パターンへ切り替える。
                  theme.brightness == Brightness.dark
                      ? 'assets/liquid-cheese-dark.svg'
                      : 'assets/liquid-cheese.svg',
                  // ダーク時は背景パターンも一段暗く抑える。
                  colorFilter: theme.brightness == Brightness.dark
                      ? ColorFilter.mode(
                          Colors.black.withValues(alpha: 0.4),
                          BlendMode.srcATop,
                        )
                      : null,
                  // 比率を維持したまま、下端基準で全画面を覆う。
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter,
                ),
              ),
              StreamBuilder<List<Grant>>(
                stream: db.grantsDao.watchAllGrants(),
                builder: (context, grantsSnapshot) {
                  if (!grantsSnapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return StreamBuilder<List<Usage>>(
                    stream: db.usagesDao.watchAllUsages(),
                    builder: (context, usagesSnapshot) {
                      if (!usagesSnapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return StreamBuilder<TimeBankData?>(
                        stream: db.timeBankDao.watchTimeBank(),
                        builder: (context, timeBankSnapshot) {
                          if (!timeBankSnapshot.hasData) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return StreamBuilder<List<HourCarryoverEvent>>(
                            stream: db.hourCarryoverEventsDao.watchAllEvents(),
                            builder: (context, carryoverSnapshot) {
                              if (!carryoverSnapshot.hasData) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }
                              final summary = _calculateSummary(
                                grantsSnapshot.data ?? const [],
                                usagesSnapshot.data ?? const [],
                                timeBankSnapshot.data,
                                carryoverSnapshot.data ?? const [],
                              );
                              return SingleChildScrollView(
                                controller: scrollController,
                                child: Column(
                                  children: [
                                    _buildHeroWithExpireCard(context, summary),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        20,
                                        20,
                                        20,
                                        24,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          const SizedBox(height: AppSpacing.sm),
                                          _buildPrimaryActions(
                                            context,
                                            summary,
                                          ),
                                          const SizedBox(
                                            height: AppSpacing.xxxl,
                                          ),
                                          Container(
                                            padding: const EdgeInsets.all(
                                              AppSpacing.lg,
                                            ),
                                            decoration: BoxDecoration(
                                              color: theme
                                                  .colorScheme
                                                  .raisedSurface,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    AppRadius.large,
                                                  ),
                                            ),
                                            child: Column(
                                              children: [
                                                _buildRecentHeader(
                                                  context,
                                                  theme,
                                                ),
                                                const SizedBox(
                                                  height: AppSpacing.sm,
                                                ),
                                                _buildRecentList(
                                                  context,
                                                  ref,
                                                  summary.recentHistory,
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(
                                            height: AppSpacing.xxl,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeroWithExpireCard(BuildContext context, _LeaveSummary summary) {
    final showExpireCard = summary.nextExpireDate != null;

    if (!showExpireCard) {
      return _buildHeroSection(context, summary, showExpireCard: false);
    }

    return Column(
      children: [
        _buildHeroSection(context, summary, showExpireCard: true),
        const SizedBox(height: AppSpacing.lg),
        Padding(
          // 警告カードはヒーローに重ねず、その直下に表示する。
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: _buildExpireCard(context, summary),
        ),
      ],
    );
  }

  Widget _buildHeroSection(
    BuildContext context,
    _LeaveSummary summary, {
    required bool showExpireCard,
  }) {
    final theme = Theme.of(context);
    final topInset = MediaQuery.of(context).padding.top;
    const curveHeight = 50.0;
    return ClipPath(
      clipper: _HeroCurveClipper(curveHeight: curveHeight),
      child: Container(
        width: double.infinity,
        // ヒーロー上余白を詰めつつ、AppBarとの重なりは避ける。
        padding: EdgeInsets.fromLTRB(24, topInset + 16, 24, curveHeight),
        child: Column(
          children: [
            // 残数表示の見出しをヒーロー内に表示する。
            Text(
              '残り',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              _formatRemainingDisplay(
                days: summary.remainingDays,
                hours: summary.timeBankEnabled ? summary.remainingHours : 0,
              ).split('\n').first,
              textAlign: TextAlign.center,
              style: theme.textTheme.displayMedium?.copyWith(
                color: theme.colorScheme.onSurface,
                // 残日数はLINE Seed JPの700ウェイトを明示する。
                fontFamily: 'LINESeedJP',
                // 残日数のみ太字にする。
                fontWeight: FontWeight.w700,
                // 複数行表示時に読みやすいよう行間を広げる。
                height: 1.3,
              ),
            ),
            Builder(
              builder: (context) {
                final remainingDisplay = _formatRemainingDisplay(
                  days: summary.remainingDays,
                  hours: summary.timeBankEnabled ? summary.remainingHours : 0,
                );
                final displayParts = remainingDisplay.split('\n');
                final hourText = displayParts.length > 1
                    ? displayParts.sublist(1).join('\n')
                    : null;
                if (hourText == null) {
                  return const SizedBox.shrink();
                }
                return Text(
                  hourText,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.displaySmall?.copyWith(
                    // 残日数と同じ文字色に揃えて一体感を持たせる。
                    color: theme.colorScheme.onSurface,
                    // 追記行も同じフォント・ウェイトに揃える。
                    fontFamily: 'LINESeedJP',
                    // 日数以外も太字に揃える。
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpireCard(BuildContext context, _LeaveSummary summary) {
    final theme = Theme.of(context);
    final dateFormatter = DateFormat('yyyy年M月d日');
    final hasExpire = summary.nextExpireDate != null;
    final title = hasExpire
        ? _buildExpireTitle(summary, dateFormatter)
        : '失効予定はありません';
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.raisedSurface,
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      child: Row(
        children: [
          // 失効予定への注意を促すためベルアイコンを表示する。
          FaIcon(FontAwesomeIcons.bell, color: theme.colorScheme.primary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(title, style: theme.textTheme.bodyLarge)],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryActions(BuildContext context, _LeaveSummary summary) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    final canRecordUsage =
        summary.remainingDays > 0 ||
        (summary.timeBankEnabled && summary.remainingHours > 0);
    // 主要操作を同じ幅で横並びにし、選択しやすくする。
    return Row(
      children: [
        Expanded(
          child: FilledButton(
            onPressed: canRecordUsage
                ? () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const RecordUsageScreen(),
                    ),
                  )
                : null,
            style: FilledButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: theme.colorScheme.onPrimary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: theme.textTheme.titleMedium?.copyWith(),
            ),
            // icon: const FaIcon(FontAwesomeIcons.penToSquare),
            child: const Text('有休を記録'),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const RecordGrantScreen(),
              ),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: theme.textTheme.titleMedium?.copyWith(),
              // セカンダリー操作はグレーの枠線でプライマリー操作と区別する。
              foregroundColor: theme.colorScheme.onSurface,
              side: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            // icon: const FaIcon(FontAwesomeIcons.plus),
            child: const Text('付与を追加'),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentHeader(BuildContext context, ThemeData theme) {
    return Row(children: [Text('履歴', style: theme.textTheme.titleMedium)]);
  }

  Widget _buildRecentList(
    BuildContext context,
    WidgetRef ref,
    List<_HistoryItem> history,
  ) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    if (history.isEmpty) {
      return const Text('履歴はまだありません');
    }

    final groupedByYear = <int, List<_HistoryItem>>{};
    for (final item in history) {
      // 履歴は年度ではなく暦年(1〜12月)でグループ化する。
      final year = item.date.year;
      groupedByYear.putIfAbsent(year, () => []).add(item);
    }
    final sortedYears = groupedByYear.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    final children = <Widget>[];

    for (var yearIndex = 0; yearIndex < sortedYears.length; yearIndex++) {
      final year = sortedYears[yearIndex];
      final items = groupedByYear[year]!;

      // 年のヘッダー
      if (yearIndex > 0) {
        children.add(const SizedBox(height: AppSpacing.lg));
      }
      children.add(
        Text(
          '$year年',
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.bold,
          ),
        ),
      );

      // その年のアイテム
      for (var i = 0; i < items.length; i++) {
        final item = items[i];
        final dateText = _formatHistoryDate(item.date);
        // 取得はメモのみ、繰越は「繰越」、通常付与はサブタイトルなし。
        final subtitleText = (() {
          if (item.usage != null) {
            final usageMemo = item.usage?.memo?.trim();
            return (usageMemo != null && usageMemo.isNotEmpty)
                ? usageMemo
                : null;
          }
          return item.grant?.grantKind == 'carryover' ||
                  item.hourCarryoverEvent != null
              ? '繰越'
              : null;
        })();
        // 履歴の増減もテーマのグレー階調で区別する。
        final amountColor = item.amountText.startsWith('-')
            ? theme.colorScheme.onSurfaceVariant
            : item.grant != null
            ? theme.colorScheme.onSurface
            : primaryColor;
        children.add(
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(dateText, style: theme.textTheme.bodyMedium),
            ),
            subtitle: subtitleText == null
                ? null
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      subtitleText,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.amountText,
                  style: TextStyle(
                    color: amountColor,
                    fontWeight: FontWeight.bold,
                    fontSize: theme.textTheme.bodyLarge?.fontSize,
                  ),
                ),
                if (item.usage != null ||
                    item.grant != null ||
                    item.hourCarryoverEvent != null) ...[
                  // 日付との視覚的な距離を詰めるため、アイコン前の余白を小さくする。
                  const SizedBox(width: AppSpacing.md),
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: IconButton(
                      icon: Icon(
                        // 編集はfa-regular系（pen）を使用する。
                        FontAwesomeIcons.pen,
                        size: AppIconSize.extraSmall,
                        color: theme.colorScheme.outline,
                      ),
                      onPressed: () {
                        if (item.usage != null) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  RecordUsageScreen(usage: item.usage),
                            ),
                          );
                        } else if (item.grant != null) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  RecordGrantScreen(grant: item.grant),
                            ),
                          );
                        } else if (item.hourCarryoverEvent != null) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => RecordHourCarryoverScreen(
                                event: item.hourCarryoverEvent,
                              ),
                            ),
                          );
                        }
                      },
                      tooltip: '編集',
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: IconButton(
                      icon: Icon(
                        // 削除はfa-regular系（trash-can）を使用する。
                        FontAwesomeIcons.trashCan,
                        size: AppIconSize.extraSmall,
                        // 削除操作であることが明確になるようエラーカラーを使う。
                        color: theme.colorScheme.error,
                      ),
                      onPressed: () {
                        if (item.usage != null) {
                          _confirmDeleteUsage(context, ref, item.usage!);
                        } else if (item.grant != null) {
                          _confirmDeleteGrant(context, ref, item.grant!);
                        } else if (item.hourCarryoverEvent != null) {
                          _confirmDeleteHourCarryover(
                            context,
                            ref,
                            item.hourCarryoverEvent!,
                          );
                        }
                      },
                      tooltip: '削除',
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
        if (i < items.length - 1) {
          children.add(const Divider(height: 1));
        }
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  void _confirmDeleteUsage(BuildContext context, WidgetRef ref, Usage usage) {
    final theme = Theme.of(context);
    final dateFormatter = DateFormat('yyyy年M月d日');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('削除の確認'),
        content: Text('${dateFormatter.format(usage.date)}の休暇記録を削除しますか？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.onSurface,
            ),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(context);
              // 時間取得の削除では日数・時間残高も同時に戻す。
              await ref.read(usageRepositoryProvider).deleteUsageById(usage.id);
              if (context.mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('休暇記録を削除しました')));
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
            child: const Text('削除'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteGrant(BuildContext context, WidgetRef ref, Grant grant) {
    final theme = Theme.of(context);
    final dateFormatter = DateFormat('yyyy年M月d日');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('削除の確認'),
        content: Text('${dateFormatter.format(grant.grantDate)}の付与記録を削除しますか？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.onSurface,
            ),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(context);
              final db = ref.read(appDatabaseProvider);
              await db.grantsDao.deleteGrant(grant.id);
              if (context.mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('付与記録を削除しました')));
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
            child: const Text('削除'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteHourCarryover(
    BuildContext context,
    WidgetRef ref,
    HourCarryoverEvent event,
  ) {
    final theme = Theme.of(context);
    final dateFormatter = DateFormat('yyyy年M月d日');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('削除の確認'),
        content: Text('${dateFormatter.format(event.date)}の時間繰越を削除しますか？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.onSurface,
            ),
            child: const Text('キャンセル'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(context);
              final db = ref.read(appDatabaseProvider);
              final timeBank = await db.timeBankDao.getTimeBank();
              final allEvents = await db.hourCarryoverEventsDao.getAllEvents();
              final allUsages = await db.usagesDao.getAllUsages();
              final nextEvents = allEvents
                  .where((candidate) => candidate.id != event.id)
                  .toList();
              final balance = LinkedLeaveBalanceCalculator.calculate(
                now: DateTime.now(),
                grants: await db.grantsDao.getAllGrants(),
                events: nextEvents,
                usages: allUsages,
              );
              if (!balance.hasEnoughDays) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('時間取得履歴との整合が取れないため削除できません')),
                  );
                }
                return;
              }
              await db.transaction(() async {
                await db.hourCarryoverEventsDao.deleteEvent(event.id);
                await db.timeBankDao.upsertTimeBank(
                  TimeBankCompanion(
                    id: const drift.Value(1),
                    enabled: drift.Value(timeBank?.enabled ?? true),
                    remainingHours: drift.Value(balance.remainingHours),
                  ),
                );
              });
              if (context.mounted) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('時間繰越を削除しました')));
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
            child: const Text('削除'),
          ),
        ],
      ),
    );
  }

  _LeaveSummary _calculateSummary(
    List<Grant> grants,
    List<Usage> usages,
    TimeBankData? timeBank,
    List<HourCarryoverEvent> hourCarryoverEvents,
  ) {
    final now = DateTime.now();
    final activeGrants =
        grants.where((grant) => grant.expireDate.isAfter(now)).toList()
          ..sort((a, b) => a.expireDate.compareTo(b.expireDate));
    final dayUsages = usages.where((usage) => usage.type == 'day').toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    final remainingLots = activeGrants
        .map((grant) => _GrantRemaining(grant: grant))
        .toList();

    for (final usage in dayUsages) {
      var remainingAmount = usage.amountDay ?? 0;
      for (final lot in remainingLots) {
        if (remainingAmount <= 0) {
          break;
        }
        final used = min(lot.remainingDays, remainingAmount);
        lot.remainingDays -= used;
        remainingAmount -= used;
      }
    }

    final linkedBalance = LinkedLeaveBalanceCalculator.calculate(
      now: now,
      grants: grants,
      usages: usages,
      events: hourCarryoverEvents,
    );
    // 時間取得のために振り替えた日数も、古い付与ロットから差し引く。
    var convertedDays = linkedBalance.convertedDays.toDouble();
    for (final lot in remainingLots) {
      if (convertedDays <= 0) break;
      final used = min(lot.remainingDays, convertedDays);
      lot.remainingDays -= used;
      convertedDays -= used;
    }

    final totalRemaining = remainingLots.fold<double>(
      0,
      (total, lot) => total + max(lot.remainingDays, 0),
    );
    final nextExpireLot = remainingLots.firstWhere(
      (lot) => lot.remainingDays > 0,
      orElse: () => _GrantRemaining.empty(),
    );

    // 履歴を付与と取得の両方から作成（初期設定フラグがtrueのusageは除外）
    final historyItems = <_HistoryItem>[];
    for (final usage in usages) {
      if (!usage.isInitial) {
        historyItems.add(_HistoryItem.fromUsage(usage));
      }
    }
    for (final grant in grants) {
      historyItems.add(_HistoryItem.fromGrant(grant));
    }
    for (final event in hourCarryoverEvents) {
      historyItems.add(_HistoryItem.fromHourCarryoverEvent(event));
    }
    // 同日では通常の付与/取得を先にし、繰越は後ろに並べる。
    historyItems.sort(_compareHistoryItems);

    final timeEnabled = timeBank?.enabled ?? false;
    final hourBalance = linkedBalance.hourBalance;
    // 時間繰越ロットのうち、現在有効で残時間がある最短失効日を求める。
    final nextExpireHourLot =
        hourCarryoverEvents
            .where(
              (event) => (hourBalance.remainingByEventId[event.id] ?? 0) > 0,
            )
            .map(
              (event) => (
                expireDate:
                    event.expireDate ??
                    HourCarryoverBalanceCalculator.calculateExpireDate(
                      event.date,
                    ),
                remainingHours: hourBalance.remainingByEventId[event.id] ?? 0,
              ),
            )
            .toList()
          ..sort((a, b) => a.expireDate.compareTo(b.expireDate));

    final nextDayExpireDate = nextExpireLot.grant?.expireDate;
    final nextDayExpireDays = nextExpireLot.grant == null
        ? null
        : nextExpireLot.remainingDays;
    final nextHourExpireDate = nextExpireHourLot.isEmpty
        ? null
        : nextExpireHourLot.first.expireDate;
    final nextHourExpireHours = nextExpireHourLot.isEmpty
        ? null
        : nextExpireHourLot.first.remainingHours;

    final nextExpireDate = nextDayExpireDate == null
        ? nextHourExpireDate
        : nextHourExpireDate == null
        ? nextDayExpireDate
        : nextDayExpireDate.isBefore(nextHourExpireDate)
        ? nextDayExpireDate
        : nextHourExpireDate;
    return _LeaveSummary(
      remainingDays: totalRemaining,
      nextExpireDate: nextExpireDate,
      nextExpireDayDate: nextDayExpireDate,
      nextExpireDays: nextDayExpireDays,
      nextExpireHourDate: nextHourExpireDate,
      nextExpireHours: nextHourExpireHours,
      timeBankEnabled: timeEnabled,
      remainingHours: timeEnabled ? linkedBalance.remainingHours : 0,
      recentHistory: historyItems,
    );
  }

  String _formatRemainingDisplay({required double days, required int hours}) {
    if (days <= 0) {
      // 日数がない場合は、時間があるときだけ時間を改行して追記する。
      return hours > 0 ? '0日\n＋$hours時間' : '0日';
    }

    final whole = days.floor();
    final hasHalf = (days - whole).abs() > 0.1;
    // 半日は日数と同一行に含め、時間があるときだけ改行する。
    var dayText = hasHalf && whole == 0 ? '半日' : '$whole日';
    if (hasHalf && whole > 0) {
      dayText = '$dayText＋半日';
    }
    if (hours > 0) {
      return '$dayText\n＋$hours時間';
    }
    return dayText;
  }

  int _compareHistoryItems(_HistoryItem a, _HistoryItem b) {
    final dateCompare = b.date.compareTo(a.date);
    if (dateCompare != 0) {
      return dateCompare;
    }
    return _historySortPriority(a).compareTo(_historySortPriority(b));
  }

  int _historySortPriority(_HistoryItem item) {
    if (item.hourCarryoverEvent != null) {
      return 2;
    }
    if (item.grant?.grantKind == 'carryover') {
      return 1;
    }
    return 0;
  }

  String _formatDaysCompact(double days) {
    if (days <= 0) {
      return '0日';
    }
    if ((days - 0.5).abs() < 0.01) {
      return '半日';
    }
    if ((days - days.roundToDouble()).abs() < 0.01) {
      return '${days.round()}日';
    }
    return '${days.toStringAsFixed(1)}日';
  }

  String _formatHistoryDate(DateTime date) {
    // 履歴項目は年を出さず、月日と曜日のみ表示する。
    const weekdays = ['月', '火', '水', '木', '金', '土', '日'];
    final weekday = weekdays[date.weekday - 1];
    return '${date.month}月${date.day}日($weekday)';
  }

  String _buildExpireTitle(_LeaveSummary summary, DateFormat formatter) {
    final nearestDate = summary.nextExpireDate;
    if (nearestDate == null) {
      return '失効予定はありません';
    }

    final dayDate = summary.nextExpireDayDate;
    final hourDate = summary.nextExpireHourDate;
    final dayAmount = summary.nextExpireDays;
    final hourAmount = summary.nextExpireHours;

    final hasDayExpire =
        dayDate != null &&
        dayAmount != null &&
        dayAmount > 0 &&
        _isSameDay(dayDate, nearestDate);
    final hasHourExpire =
        hourDate != null &&
        hourAmount != null &&
        hourAmount > 0 &&
        _isSameDay(hourDate, nearestDate);

    if (hasDayExpire && hasHourExpire) {
      return '${formatter.format(nearestDate)}に${_formatDaysCompact(dayAmount)}と$hourAmount時間失効';
    }
    if (hasDayExpire) {
      return '${formatter.format(nearestDate)}に${_formatDaysCompact(dayAmount)}失効';
    }
    if (hasHourExpire) {
      return '${formatter.format(nearestDate)}に$hourAmount時間失効';
    }
    return '失効予定はありません';
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

class _LeaveSummary {
  const _LeaveSummary({
    required this.remainingDays,
    required this.nextExpireDate,
    required this.nextExpireDayDate,
    required this.nextExpireDays,
    required this.nextExpireHourDate,
    required this.nextExpireHours,
    required this.timeBankEnabled,
    required this.remainingHours,
    required this.recentHistory,
  });

  final double remainingDays;
  final DateTime? nextExpireDate;
  final DateTime? nextExpireDayDate;
  final double? nextExpireDays;
  final DateTime? nextExpireHourDate;
  final int? nextExpireHours;
  final bool timeBankEnabled;
  final int remainingHours;
  final List<_HistoryItem> recentHistory;
}

class _GrantRemaining {
  _GrantRemaining({required this.grant})
    : remainingDays = grant?.grantedDays ?? 0;

  _GrantRemaining.empty() : grant = null, remainingDays = 0;

  final Grant? grant;
  double remainingDays;
}

class _HistoryItem {
  const _HistoryItem({
    required this.date,
    required this.label,
    required this.amountText,
    required this.icon,
    required this.isGrant,
    this.usage,
    this.grant,
    this.hourCarryoverEvent,
  });

  factory _HistoryItem.fromUsage(Usage usage) {
    final label = usage.type == 'hour'
        ? '時間休'
        : (usage.amountDay ?? 0) >= 1
        ? '全休'
        : '半休';
    String amountText;
    if (usage.type == 'hour') {
      amountText = '- ${usage.amountHour ?? 0}時間';
    } else {
      final days = usage.amountDay ?? 0;
      final whole = days.floor();
      final hasHalf = (days - whole).abs() > 0.1;
      if (whole == 0 && hasHalf) {
        amountText = '- 半日';
      } else if (hasHalf) {
        amountText = '- $whole日半';
      } else {
        amountText = '- $whole日';
      }
    }
    final icon = usage.type == 'hour'
        ? FontAwesomeIcons.clock
        : FontAwesomeIcons.calendarCheck;
    return _HistoryItem(
      date: usage.date,
      label: label,
      amountText: amountText,
      icon: icon,
      isGrant: false,
      usage: usage,
    );
  }

  factory _HistoryItem.fromGrant(Grant grant) {
    final days = grant.grantedDays;
    final whole = days.floor();
    final hasHalf = (days - whole).abs() > 0.1;
    String amountText;
    if (whole == 0 && hasHalf) {
      amountText = '+ 半日';
    } else if (hasHalf) {
      amountText = '+ $whole日半';
    } else {
      amountText = '+ $whole日';
    }
    // 付与種別に応じて履歴ラベルを切り替える。
    final label = grant.grantKind == 'carryover' ? '繰越' : '定期付与';
    return _HistoryItem(
      date: grant.grantDate,
      label: label,
      amountText: amountText,
      icon: FontAwesomeIcons.calendarPlus,
      isGrant: true,
      grant: grant,
    );
  }

  factory _HistoryItem.fromHourCarryoverEvent(HourCarryoverEvent event) {
    return _HistoryItem(
      date: event.date,
      label: '繰越',
      amountText: '+ ${event.hours}時間',
      icon: FontAwesomeIcons.clock,
      isGrant: true,
      hourCarryoverEvent: event,
    );
  }

  final DateTime date;
  final String label;
  final String amountText;
  final IconData icon;
  final bool isGrant;
  final Usage? usage;
  final Grant? grant;
  final HourCarryoverEvent? hourCarryoverEvent;
}

class _HeroCurveClipper extends CustomClipper<Path> {
  const _HeroCurveClipper({required this.curveHeight});

  final double curveHeight;

  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - curveHeight);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + curveHeight,
      size.width,
      size.height - curveHeight,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant _HeroCurveClipper oldClipper) {
    return oldClipper.curveHeight != curveHeight;
  }
}
