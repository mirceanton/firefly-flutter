import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../application/reports_providers.dart';

const _palette = [
  Color(0xFF2E7D6B),
  Color(0xFF5C6BC0),
  Color(0xFFEF6C00),
  Color(0xFFAD1457),
  Color(0xFF00838F),
  Color(0xFF9E9D24),
  Color(0xFF6D4C41),
  Color(0xFF1565C0),
  Color(0xFFC62828),
  Color(0xFF4527A0),
];

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final range = ref.watch(reportDateRangeProvider);
    final dateFormat = DateFormat.yMMMd();

    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(expenseByCategoryProvider);
          ref.invalidate(expenseByTagProvider);
          ref.invalidate(incomeExpenseSummaryProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(DateTime.now().year - 10),
                  lastDate: DateTime(DateTime.now().year + 1),
                  initialDateRange: range,
                );
                if (picked != null) {
                  ref.read(reportDateRangeProvider.notifier).set(picked);
                }
              },
              icon: const Icon(Icons.date_range_outlined),
              label: Text(
                '${dateFormat.format(range.start)} – ${dateFormat.format(range.end)}',
              ),
            ),
            const SizedBox(height: 16),
            const _IncomeExpenseCard(),
            const SizedBox(height: 24),
            Text('By category', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _Breakdown(provider: expenseByCategoryProvider),
            const SizedBox(height: 24),
            Text('By tag', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _Breakdown(provider: expenseByTagProvider),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _IncomeExpenseCard extends ConsumerWidget {
  const _IncomeExpenseCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(incomeExpenseSummaryProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: AsyncValueView(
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
                  color: AppTheme.income,
                ),
                _SummaryStat(
                  label: 'Expense',
                  value: money(summary.expense),
                  color: AppTheme.expense,
                ),
                _SummaryStat(
                  label: 'Net',
                  value: money(summary.net),
                  color: summary.net >= 0 ? AppTheme.income : AppTheme.expense,
                ),
              ],
            );
          },
        ),
      ),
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
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: color, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _Breakdown extends ConsumerWidget {
  const _Breakdown({required this.provider});

  final FutureProvider<List<ReportEntry>> provider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesAsync = ref.watch(provider);
    return AsyncValueView(
      value: entriesAsync,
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
            SizedBox(
              height: 180,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                  sections: [
                    for (var i = 0; i < entries.length; i++)
                      PieChartSectionData(
                        value: entries[i].amount,
                        color: _palette[i % _palette.length],
                        title: '',
                        radius: 50,
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < entries.length; i++)
              _BreakdownRow(
                color: _palette[i % _palette.length],
                entry: entries[i],
                fraction: total == 0 ? 0 : entries[i].amount / total,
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
    required this.fraction,
  });

  final Color color;
  final ReportEntry entry;
  final double fraction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(entry.label, overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(width: 8),
          Text(
            '${(fraction * 100).toStringAsFixed(0)}%',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(width: 8),
          Text(
            Money(entry.amount, entry.currencyCode).format(),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
