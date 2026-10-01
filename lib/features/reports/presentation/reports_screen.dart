import 'package:built_collection/built_collection.dart';
import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/gestures.dart' show kDoubleTapTimeout;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/date_period.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/period_dropdown.dart';
import '../../../core/widgets/section_kicker.dart';
import '../../categories/application/categories_providers.dart';
import '../../dashboard/application/dashboard_providers.dart';
import '../application/reports_providers.dart';
import 'breakdown_pie_chart.dart';
import 'breakdown_skeleton.dart';

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(reportPeriodProvider);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(expenseByCategoryProvider);
            ref.invalidate(expenseByTagProvider);
            ref.invalidate(expenseByMerchantProvider);
            ref.invalidate(incomeByCategoryProvider);
            ref.invalidate(incomeExpenseSummaryProvider);
            ref.invalidate(incomeBySourceProvider);
            ref.invalidate(netWorthTrendProvider);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.xxl,
            ),
            children: [
              SectionKicker(
                formatDateRangeLabel(period.range()),
                trailing: const _ReportsPeriodDropdown(),
              ),
              const SizedBox(height: AppSpacing.xl),
              const _BalanceTrendCard(),
              const SizedBox(height: AppSpacing.xl),
              const _IncomeExpenseFocusRow(),
              const SizedBox(height: AppSpacing.xl),
              const _BreakdownSection(),
              const SizedBox(height: AppSpacing.xxl),
              Text('BY TAG', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: AppSpacing.sm),
              const _TagBreakdown(),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportsPeriodDropdown extends ConsumerWidget {
  const _ReportsPeriodDropdown();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(reportPeriodProvider);
    return PeriodDropdown(
      selected: period,
      onChanged: (p) => ref.read(reportPeriodProvider.notifier).set(p),
    );
  }
}

class _BalanceTrendCard extends ConsumerWidget {
  const _BalanceTrendCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final trendAsync = ref.watch(netWorthTrendProvider);
    final accounts = ref.watch(assetAccountsProvider).value ?? const [];
    final currencyCode = accounts.isNotEmpty
        ? (accounts.first.attributes.currencyCode ?? '')
        : '';

    return AsyncValueView(
      value: trendAsync,
      onRetry: () => ref.invalidate(netWorthTrendProvider),
      data: (points) {
        if (points.length < 2) return const SizedBox.shrink();
        final current = points.last.balance;
        final minY = points
            .map((p) => p.balance)
            .reduce((a, b) => a < b ? a : b);
        final maxY = points
            .map((p) => p.balance)
            .reduce((a, b) => a > b ? a : b);
        final padding = ((maxY - minY).abs() * 0.1).clamp(1, double.infinity);
        return Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: AppRadius.mediumBorder,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      'NET WORTH',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                  Text(
                    Money(current, currencyCode).format(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                height: 140,
                child: LineChart(
                  LineChartData(
                    minY: minY - padding,
                    maxY: maxY + padding,
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    lineTouchData: const LineTouchData(enabled: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: [
                          for (var i = 0; i < points.length; i++)
                            FlSpot(i.toDouble(), points[i].balance),
                        ],
                        isCurved: true,
                        color: colors.transfer,
                        barWidth: 2,
                        dotData: const FlDotData(show: false),
                        belowBarData: BarAreaData(
                          show: true,
                          color: colors.transfer.withValues(alpha: 0.12),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _IncomeExpenseFocusRow extends ConsumerWidget {
  const _IncomeExpenseFocusRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(incomeExpenseSummaryProvider);
    final colors = context.colors;
    final focus = ref.watch(reportsFocusProvider);
    return Row(
      children: [
        Expanded(
          child: AsyncValueView(
            value: summaryAsync,
            onRetry: () => ref.invalidate(incomeExpenseSummaryProvider),
            data: (summary) {
              String money(double amount) =>
                  Money(amount, summary.currencyCode).format();
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _FocusStat(
                    label: 'Income',
                    value: money(summary.income),
                    color: colors.income,
                    selected: focus == ReportsFocus.income,
                    onTap: () => ref
                        .read(reportsFocusProvider.notifier)
                        .set(ReportsFocus.income),
                  ),
                  _FocusStat(
                    label: 'Expense',
                    value: money(summary.expense),
                    color: colors.expense,
                    selected: focus == ReportsFocus.expense,
                    onTap: () => ref
                        .read(reportsFocusProvider.notifier)
                        .set(ReportsFocus.expense),
                  ),
                ],
              );
            },
          ),
        ),
        const _ModeToggle(),
      ],
    );
  }
}

/// A compact vertical icon toggle for [reportsGroupModeProvider] — swapped
/// out for the old full-width segmented control, which was too visually
/// heavy sitting under the income/expense row. Icons only (a [Tooltip]
/// carries the label on hover/long-press) to keep it small enough to sit
/// beside the stats instead of on its own row.
class _ModeToggle extends ConsumerWidget {
  const _ModeToggle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final mode = ref.watch(reportsGroupModeProvider);
    final isIncome = ref.watch(reportsFocusProvider) == ReportsFocus.income;

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        border: Border.all(color: colors.divider),
        borderRadius: AppRadius.mediumBorder,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ModeToggleButton(
            icon: Icons.folder_outlined,
            tooltip: 'Category',
            selected: mode == ReportsGroupMode.category,
            onTap: () => ref
                .read(reportsGroupModeProvider.notifier)
                .set(ReportsGroupMode.category),
          ),
          _ModeToggleButton(
            icon: isIncome
                ? Icons.account_balance_outlined
                : Icons.storefront_outlined,
            tooltip: isIncome ? 'Source' : 'Merchant',
            selected: mode == ReportsGroupMode.account,
            onTap: () => ref
                .read(reportsGroupModeProvider.notifier)
                .set(ReportsGroupMode.account),
          ),
        ],
      ),
    );
  }
}

class _ModeToggleButton extends StatelessWidget {
  const _ModeToggleButton({
    required this.icon,
    required this.tooltip,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.smallBorder,
        child: Tooltip(
          message: tooltip,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 32,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? colors.accent : Colors.transparent,
              borderRadius: AppRadius.smallBorder,
            ),
            child: Icon(
              icon,
              size: 16,
              color: selected
                  ? Theme.of(context).colorScheme.onPrimary
                  : colors.text.withValues(alpha: 0.6),
            ),
          ),
        ),
      ),
    );
  }
}

class _FocusStat extends StatelessWidget {
  const _FocusStat({
    required this.label,
    required this.value,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String value;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final dim = colors.text.withValues(alpha: 0.35);
    final tint = selected ? color : dim;
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.mediumBorder,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Column(
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: tint,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: tint,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w400,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 4),
            Container(
              height: 2,
              width: 28,
              color: selected ? color : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}

/// The pie chart + category/account toggle + breakdown list beneath the
/// income/expense focus row — swaps data source based on [reportsFocusProvider]
/// and [reportsGroupModeProvider].
class _BreakdownSection extends ConsumerWidget {
  const _BreakdownSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final focus = ref.watch(reportsFocusProvider);
    final mode = ref.watch(reportsGroupModeProvider);
    final isIncome = focus == ReportsFocus.income;

    final provider = switch ((focus, mode)) {
      (ReportsFocus.income, ReportsGroupMode.category) =>
        incomeByCategoryProvider,
      (ReportsFocus.income, ReportsGroupMode.account) => incomeBySourceProvider,
      (ReportsFocus.expense, ReportsGroupMode.category) =>
        expenseByCategoryProvider,
      (ReportsFocus.expense, ReportsGroupMode.account) =>
        expenseByMerchantProvider,
    };
    final entriesAsync = ref.watch(provider);
    final noun = isIncome ? 'income' : 'spending';
    final byWhat = mode == ReportsGroupMode.category
        ? 'CATEGORY'
        : (isIncome ? 'SOURCE' : 'MERCHANT');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${isIncome ? 'INCOME' : 'SPENDING'} BY $byWhat',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: AppSpacing.lg),
        AsyncValueView(
          value: entriesAsync,
          onRetry: () => ref.invalidate(provider),
          loading: () => const BreakdownSkeleton(),
          data: (entries) {
            if (entries.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Center(child: Text('No $noun in this range.')),
              );
            }
            final total = entries.fold<double>(0, (sum, e) => sum + e.amount);
            final currencyCode = entries.first.currencyCode;
            Color colorAt(int i) =>
                colors.categoryPalette[i % colors.categoryPalette.length];
            return Column(
              children: [
                BreakdownPieChart(
                  entries: entries,
                  colorAt: colorAt,
                  currencyCode: currencyCode,
                ),
                const SizedBox(height: AppSpacing.md),
                for (var i = 0; i < entries.length; i++)
                  _BreakdownRow(
                    color: colorAt(i),
                    entry: entries[i],
                    barFraction: total == 0 ? 0 : entries[i].amount / total,
                    caption: total == 0
                        ? null
                        : '${(entries[i].amount / total * 100).toStringAsFixed(1)}% of $noun',
                    onDoubleTap: () => _openBreakdownEntry(
                      context,
                      ref,
                      focus: focus,
                      mode: mode,
                      entry: entries[i],
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _TagBreakdown extends ConsumerWidget {
  const _TagBreakdown();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final entriesAsync = ref.watch(expenseByTagProvider);
    return AsyncValueView(
      value: entriesAsync,
      onRetry: () => ref.invalidate(expenseByTagProvider),
      data: (entries) {
        if (entries.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: Text('No tagged spending in this range.')),
          );
        }
        final maxVal = entries
            .map((e) => e.amount)
            .reduce((a, b) => a > b ? a : b);
        return Column(
          children: [
            for (var i = 0; i < entries.length; i++)
              _BreakdownRow(
                color:
                    colors.categoryPalette[i % colors.categoryPalette.length],
                entry: entries[i],
                barFraction: maxVal == 0 ? 0 : entries[i].amount / maxVal,
                caption: null,
                onDoubleTap: () => _openTag(context, entries[i]),
              ),
          ],
        );
      },
    );
  }
}

/// Firefly identifies tags by the tag string itself (not a numeric id), so
/// this needs no lookup — unlike categories/accounts below.
void _openTag(BuildContext context, ReportEntry entry) {
  context.push('/organize/tags/${Uri.encodeComponent(entry.label)}');
}

/// Report entries only carry a display name (Firefly's insight endpoints
/// don't return ids), so opening a category or account page means resolving
/// that name back to an id first — except the synthetic "Uncategorized"
/// row, which has no id to resolve and instead opens a dedicated
/// transactions-with-no-category view.
Future<void> _openBreakdownEntry(
  BuildContext context,
  WidgetRef ref, {
  required ReportsFocus focus,
  required ReportsGroupMode mode,
  required ReportEntry entry,
}) async {
  if (mode == ReportsGroupMode.category && entry.label == uncategorizedLabel) {
    context.push(
      '/organize/uncategorized/${focus == ReportsFocus.income ? 'income' : 'expense'}',
    );
    return;
  }

  if (mode == ReportsGroupMode.category) {
    final categories = await ref.read(categoriesListProvider.future);
    final match = categories.firstWhereOrNull(
      (c) => c.attributes.name == entry.label,
    );
    if (match == null) {
      if (context.mounted) _showNoDetailPage(context);
      return;
    }
    if (context.mounted) context.push('/organize/categories/${match.id}');
    return;
  }

  // Account mode: income's "source" accounts and expense's "merchant"
  // accounts are Firefly revenue/expense-type accounts respectively, which
  // never show up in assetAccountsProvider — resolve the id via autocomplete
  // instead of a plain listAccount(type: asset).
  try {
    final response = await ref
        .read(autocompleteApiProvider)
        .getAccountsAC(
          query: entry.label,
          types: BuiltList<AccountTypeFilter>([
            focus == ReportsFocus.income
                ? AccountTypeFilter.revenue
                : AccountTypeFilter.expense,
          ]),
          limit: 20,
        );
    final match = response.data?.toList().firstWhereOrNull(
      (a) => a.name == entry.label,
    );
    if (match == null) {
      if (context.mounted) _showNoDetailPage(context);
      return;
    }
    if (context.mounted) context.push('/accounts/${match.id}');
  } on DioException {
    if (context.mounted) _showNoDetailPage(context);
  }
}

void _showNoDetailPage(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Couldn't find a page for that entry.")),
  );
}

class _BreakdownRow extends StatefulWidget {
  const _BreakdownRow({
    required this.color,
    required this.entry,
    required this.barFraction,
    required this.caption,
    this.onDoubleTap,
  });

  final Color color;
  final ReportEntry entry;
  final double barFraction;
  final String? caption;
  final VoidCallback? onDoubleTap;

  @override
  State<_BreakdownRow> createState() => _BreakdownRowState();
}

class _BreakdownRowState extends State<_BreakdownRow> {
  // Manual double-tap detection, timestamp-based instead of Flutter's built-in
  // onDoubleTap.
  //
  // InkWell's gesture arena holds every tap-up for the full double-tap
  // timeout window before committing to a splash whenever onDoubleTap is
  // registered (even with onTap left unset), since it can't yet rule out
  // that a second tap is coming. That makes the ink feedback on an ordinary
  // single tap feel laggy. Using only onTap here avoids that arena
  // disambiguation entirely, so the splash shows immediately; we recover
  // double-tap-to-navigate by comparing this tap's timestamp against the
  // last one ourselves, using the same window (kDoubleTapTimeout) Flutter's
  // own recognizer would have used.
  DateTime? _lastTapTime;

  void _handleTap() {
    final now = DateTime.now();
    final lastTap = _lastTapTime;
    if (lastTap != null && now.difference(lastTap) <= kDoubleTapTimeout) {
      _lastTapTime = null;
      widget.onDoubleTap?.call();
    } else {
      _lastTapTime = now;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onDoubleTap == null ? null : _handleTap,
        borderRadius: AppRadius.mediumBorder,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 6,
                height: 32,
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius: AppRadius.smallBorder,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.entry.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        Text(
                          Money(
                            widget.entry.amount,
                            widget.entry.currencyCode,
                          ).format(),
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: AppRadius.smallBorder,
                      child: LinearProgressIndicator(
                        value: widget.barFraction.clamp(0, 1).toDouble(),
                        minHeight: 4,
                        backgroundColor: colors.divider,
                        valueColor: AlwaysStoppedAnimation(widget.color),
                      ),
                    ),
                    if (widget.caption != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        widget.caption!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
