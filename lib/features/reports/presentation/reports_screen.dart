import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/section_kicker.dart';
import '../../dashboard/application/dashboard_providers.dart';
import '../application/reports_providers.dart';
import 'sankey_chart.dart';

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(expenseByCategoryProvider);
            ref.invalidate(expenseByTagProvider);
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
              SectionKicker('Reports', trailing: const _PeriodDropdown()),
              const SizedBox(height: AppSpacing.xl),
              const _BalanceTrendCard(),
              const SizedBox(height: AppSpacing.xl),
              const _IncomeExpenseRow(),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                'INCOME → SPENDING',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              const _SankeySection(),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                'BY CATEGORY',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: AppSpacing.sm),
              const _CategoryBreakdown(),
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

class _PeriodDropdown extends ConsumerWidget {
  const _PeriodDropdown();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final period = ref.watch(reportPeriodProvider);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.divider),
        borderRadius: AppRadius.mediumBorder,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<ReportPeriod>(
          value: period,
          isDense: true,
          icon: Icon(
            Icons.expand_more,
            size: 18,
            color: colors.text.withValues(alpha: 0.6),
          ),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: colors.text,
            fontWeight: FontWeight.w600,
          ),
          items: [
            for (final p in ReportPeriod.values)
              DropdownMenuItem(value: p, child: Text(p.label)),
          ],
          onChanged: (p) {
            if (p != null) ref.read(reportPeriodProvider.notifier).set(p);
          },
        ),
      ),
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
                      'BALANCE · LAST 12 MONTHS',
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

class _IncomeExpenseRow extends ConsumerWidget {
  const _IncomeExpenseRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(incomeExpenseSummaryProvider);
    final colors = context.colors;
    return AsyncValueView(
      value: summaryAsync,
      onRetry: () => ref.invalidate(incomeExpenseSummaryProvider),
      data: (summary) {
        String money(double amount) =>
            Money(amount, summary.currencyCode).format();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _SummaryStat(
              label: 'Income',
              value: money(summary.income),
              color: colors.income,
            ),
            _SummaryStat(
              label: 'Expense',
              value: money(summary.expense),
              color: colors.expense,
            ),
            _SummaryStat(
              label: 'Net',
              value: money(summary.net),
              color: summary.net >= 0 ? colors.income : colors.expense,
            ),
          ],
        );
      },
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: color,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class _SankeySection extends ConsumerWidget {
  const _SankeySection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final incomeAsync = ref.watch(incomeBySourceProvider);
    final expenseAsync = ref.watch(expenseByCategoryProvider);
    final summaryAsync = ref.watch(incomeExpenseSummaryProvider);

    if (!incomeAsync.hasValue ||
        !expenseAsync.hasValue ||
        !summaryAsync.hasValue) {
      if (incomeAsync.hasError ||
          expenseAsync.hasError ||
          summaryAsync.hasError) {
        return const SizedBox.shrink();
      }
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final incomeSources = incomeAsync.requireValue;
    final expenseCategories = expenseAsync.requireValue;
    final savings = summaryAsync.requireValue.net
        .clamp(0, double.infinity)
        .toDouble();
    final currencyCode = expenseCategories.isNotEmpty
        ? expenseCategories.first.currencyCode
        : (incomeSources.isNotEmpty ? incomeSources.first.currencyCode : '');

    return SankeyChart(
      incomeSources: incomeSources,
      expenseCategories: expenseCategories,
      savings: savings,
      currencyCode: currencyCode,
    );
  }
}

class _CategoryBreakdown extends ConsumerWidget {
  const _CategoryBreakdown();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final entriesAsync = ref.watch(expenseByCategoryProvider);
    return AsyncValueView(
      value: entriesAsync,
      onRetry: () => ref.invalidate(expenseByCategoryProvider),
      data: (entries) {
        if (entries.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: Text('No spending in this range.')),
          );
        }
        final total = entries.fold<double>(0, (sum, e) => sum + e.amount);
        return Column(
          children: [
            for (var i = 0; i < entries.length; i++)
              _BreakdownRow(
                color:
                    colors.categoryPalette[i % colors.categoryPalette.length],
                entry: entries[i],
                barFraction: total == 0 ? 0 : entries[i].amount / total,
                caption: total == 0
                    ? null
                    : '${(entries[i].amount / total * 100).toStringAsFixed(1)}% of spending',
              ),
          ],
        );
      },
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
              ),
          ],
        );
      },
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({
    required this.color,
    required this.entry,
    required this.barFraction,
    required this.caption,
  });

  final Color color;
  final ReportEntry entry;
  final double barFraction;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 6,
            height: 32,
            decoration: BoxDecoration(
              color: color,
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
                        entry.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    Text(
                      Money(entry.amount, entry.currencyCode).format(),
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
                    value: barFraction.clamp(0, 1).toDouble(),
                    minHeight: 4,
                    backgroundColor: colors.divider,
                    valueColor: AlwaysStoppedAnimation(color),
                  ),
                ),
                if (caption != null) ...[
                  const SizedBox(height: 4),
                  Text(caption!, style: Theme.of(context).textTheme.bodySmall),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
