import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/providers/ledger_revision_provider.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/accent_fab.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/period_dropdown.dart';
import '../../transactions/presentation/date_grouped_transaction_list.dart';
import '../../transactions/presentation/transaction_form_screen.dart';
import '../application/account_providers.dart';
import 'account_form_dialog.dart';

class AccountDetailScreen extends ConsumerWidget {
  const AccountDetailScreen({super.key, required this.accountId});

  final String accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountAsync = ref.watch(accountByIdProvider(accountId));
    final period = ref.watch(accountDetailPeriodProvider);
    final account = accountAsync.value;
    // Editing/deleting is scoped to asset accounts (the only type this app
    // lets users create) — the role picker in the form only makes sense for
    // asset accounts, and Firefly mostly auto-manages expense/revenue
    // accounts from transaction counterparties.
    final canManage =
        account?.attributes.type == ShortAccountTypeProperty.asset;

    return Scaffold(
      appBar: AppBar(
        title: Text(account?.attributes.name ?? 'Account'),
        actions: [
          if (canManage) ...[
            IconButton(
              tooltip: 'Edit',
              onPressed: () => _edit(context, account!),
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              tooltip: 'Delete',
              onPressed: () => _delete(context, ref, account!),
              icon: const Icon(Icons.delete_outline),
            ),
          ],
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.lg),
            child: PeriodDropdown(
              selected: period,
              onChanged: (p) =>
                  ref.read(accountDetailPeriodProvider.notifier).set(p),
            ),
          ),
        ],
      ),
      floatingActionButton: AccentFab(
        onTap: () => context.push(
          '/transactions/new',
          extra: TransactionFormPreset(
            accountId: accountId,
            accountName: account?.attributes.name ?? '',
            type: TransactionTypeProperty.withdrawal,
            locked: true,
          ),
        ),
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
            return ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.xxl,
              ),
              children: [
                _BalanceHistoryCard(accountId: accountId),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'TRANSACTIONS',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                _AccountTransactions(accountId: accountId),
                const SizedBox(height: 72),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context, AccountRead account) {
    return showAccountFormDialog(context, editing: account);
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    AccountRead account,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete "${account.attributes.name}"?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await ref.read(accountsApiProvider).deleteAccount(id: account.id);
      ref.read(ledgerRevisionProvider.notifier).bump();
      if (context.mounted) context.go('/accounts');
    } on DioException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FireflyException.fromDioException(e).message)),
        );
      }
    }
  }
}

class _BalanceHistoryCard extends ConsumerWidget {
  const _BalanceHistoryCard({required this.accountId});

  final String accountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final accountAsync = ref.watch(accountByIdProvider(accountId));
    final historyAsync = ref.watch(accountBalanceHistoryProvider(accountId));
    final balance = accountAsync.whenOrNull(
      data: (account) => Money.parse(
        account.attributes.currentBalance,
        account.attributes.currencyCode,
      ),
    );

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
                  'BALANCE',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              if (balance != null)
                Text(
                  balance.format(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: context.amountColor(balance.amount),
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          AsyncValueView(
            value: historyAsync,
            onRetry: () =>
                ref.invalidate(accountBalanceHistoryProvider(accountId)),
            data: (points) {
              if (points.length < 2) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text(
                      'Not enough data for this period.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                );
              }
              final minY = points
                  .map((p) => p.balance)
                  .reduce((a, b) => a < b ? a : b);
              final maxY = points
                  .map((p) => p.balance)
                  .reduce((a, b) => a > b ? a : b);
              final padding = ((maxY - minY).abs() * 0.1).clamp(
                1,
                double.infinity,
              );
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  const SizedBox(height: AppSpacing.sm),
                  Row(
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
                ],
              );
            },
          ),
        ],
      ),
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
            child: Center(child: Text('No transactions in this period.')),
          );
        }
        return DateGroupedTransactionList(transactions: transactions);
      },
    );
  }
}
