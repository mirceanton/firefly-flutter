import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../transactions/presentation/transaction_tile.dart';
import '../application/account_providers.dart';

class AccountDetailScreen extends ConsumerWidget {
  const AccountDetailScreen({super.key, required this.accountId});

  final String accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountAsync = ref.watch(accountByIdProvider(accountId));

    return Scaffold(
      appBar: AppBar(
        title: Text(accountAsync.value?.attributes.name ?? 'Account'),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(accountByIdProvider(accountId));
          ref.invalidate(accountTransactionsProvider(accountId));
          ref.invalidate(accountBalanceHistoryProvider(accountId));
        },
        child: AsyncValueView(
          value: accountAsync,
          onRetry: () => ref.invalidate(accountByIdProvider(accountId)),
          data: (account) {
            final balance = Money.parse(
              account.attributes.currentBalance,
              account.attributes.currencyCode,
            );
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Current balance',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          balance.format(),
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                color: context.amountColor(balance.amount),
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _BalanceHistoryChart(accountId: accountId),
                const SizedBox(height: 24),
                Text(
                  'Transactions',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                _AccountTransactions(accountId: accountId),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _BalanceHistoryChart extends ConsumerWidget {
  const _BalanceHistoryChart({required this.accountId});

  final String accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(accountBalanceHistoryProvider(accountId));
    return AsyncValueView(
      value: historyAsync,
      data: (points) {
        if (points.length < 2) return const SizedBox.shrink();
        final color = Theme.of(context).colorScheme.primary;
        final minY = points
            .map((p) => p.balance)
            .reduce((a, b) => a < b ? a : b);
        final maxY = points
            .map((p) => p.balance)
            .reduce((a, b) => a > b ? a : b);
        final padding = ((maxY - minY).abs() * 0.1).clamp(1, double.infinity);
        return Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    'Last 90 days',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                SizedBox(
                  height: 160,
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
                          color: color,
                          barWidth: 2,
                          dotData: const FlDotData(show: false),
                          belowBarData: BarAreaData(
                            show: true,
                            color: color.withValues(alpha: 0.12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        DateFormat.MMMd().format(points.first.date.toLocal()),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        DateFormat.MMMd().format(points.last.date.toLocal()),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AccountTransactions extends ConsumerWidget {
  const _AccountTransactions({required this.accountId});

  final String accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(accountTransactionsProvider(accountId));
    return AsyncValueView(
      value: transactionsAsync,
      onRetry: () => ref.invalidate(accountTransactionsProvider(accountId)),
      data: (transactions) {
        if (transactions.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(child: Text('No transactions yet.')),
          );
        }
        return Column(
          children: [
            for (final transaction in transactions)
              TransactionTile(transaction: transaction),
          ],
        );
      },
    );
  }
}
