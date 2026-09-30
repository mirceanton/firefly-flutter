import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/date_period.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/period_dropdown.dart';
import '../../transactions/presentation/date_grouped_transaction_list.dart';
import '../application/organize_detail_providers.dart';
import '../domain/spending_bucket.dart';
import 'item_icon_badge.dart';
import 'spending_bar_chart.dart';

enum DetailAction { edit, delete }

/// Shared shape for "one thing, period-scoped spending chart + transaction
/// list" detail pages — category, tag, and uncategorized (in
/// [OrganizeItemDetailScreen]), and budgets, which have the same layout but
/// live in a different feature and aren't a classification concept.
class DetailScaffold extends ConsumerWidget {
  const DetailScaffold({
    super.key,
    required this.title,
    required this.iconType,
    required this.iconModelId,
    required this.iconFallback,
    required this.iconTint,
    required this.iconTintBg,
    required this.transactionsAsync,
    required this.matches,
    required this.emptyLabel,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
  });

  final String title;
  final AttachableType iconType;
  final String? iconModelId;
  final IconData iconFallback;
  final Color iconTint;
  final Color iconTintBg;
  final AsyncValue<List<TransactionRead>> transactionsAsync;
  final bool Function(TransactionSplit split) matches;
  final String emptyLabel;
  final Future<void> Function() onRefresh;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(organizeDetailPeriodProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            if (iconModelId != null) ...[
              ItemIconBadge(
                type: iconType,
                modelId: iconModelId!,
                fallbackIcon: iconFallback,
                tint: iconTint,
                tintBg: iconTintBg,
                size: 28,
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
            Expanded(child: Text(title, overflow: TextOverflow.ellipsis)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: PeriodDropdown(
              selected: period,
              onChanged: (p) =>
                  ref.read(organizeDetailPeriodProvider.notifier).set(p),
            ),
          ),
          if (onEdit != null || onDelete != null)
            PopupMenuButton<DetailAction>(
              tooltip: 'More',
              onSelected: (action) {
                switch (action) {
                  case DetailAction.edit:
                    onEdit?.call();
                  case DetailAction.delete:
                    onDelete?.call();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: DetailAction.edit,
                  enabled: onEdit != null,
                  child: const Text('Edit'),
                ),
                PopupMenuItem(
                  value: DetailAction.delete,
                  enabled: onDelete != null,
                  child: const Text('Delete'),
                ),
              ],
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: AsyncValueView(
          value: transactionsAsync,
          onRetry: () => onRefresh(),
          data: (transactions) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.xxl,
              ),
              children: [
                _SpendingCard(
                  transactions: transactions,
                  matches: matches,
                  period: period,
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'TRANSACTIONS',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                if (transactions.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: Text(emptyLabel)),
                  )
                else
                  DateGroupedTransactionList(transactions: transactions),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SpendingCard extends ConsumerWidget {
  const _SpendingCard({
    required this.transactions,
    required this.matches,
    required this.period,
  });

  final List<TransactionRead> transactions;
  final bool Function(TransactionSplit split) matches;
  final DatePeriod period;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final selectedBucket = ref.watch(organizeDetailBucketProvider);
    // Graying out an invalid option in the menu keeps the user's underlying
    // preference intact (it re-enables itself if they pick a wider period
    // later) rather than silently overwriting it — this is purely a
    // display-time fallback.
    final bucket = isBucketAllowed(period, selectedBucket)
        ? selectedBucket
        : SpendingBucket.day;
    final points = bucketWithdrawals(
      transactions: transactions,
      bucket: bucket,
      matches: matches,
    );
    final currencyCode = _firstCurrencyCode(transactions);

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
            children: [
              Expanded(
                child: Text(
                  'SPENDING · BY ${bucket.label.toUpperCase()}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              PopupMenuButton<SpendingBucket>(
                tooltip: 'Bucket size',
                icon: Icon(
                  Icons.more_vert,
                  size: 18,
                  color: colors.text.withValues(alpha: 0.6),
                ),
                onSelected: (b) =>
                    ref.read(organizeDetailBucketProvider.notifier).set(b),
                itemBuilder: (context) => [
                  for (final b in SpendingBucket.values)
                    PopupMenuItem(
                      value: b,
                      enabled: isBucketAllowed(period, b),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 20,
                            child: b == bucket
                                ? Icon(
                                    Icons.check,
                                    size: 16,
                                    color: colors.accent,
                                  )
                                : null,
                          ),
                          Text(b.label),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SpendingBarChart(
            points: points,
            bucket: bucket,
            currencyCode: currencyCode,
          ),
        ],
      ),
    );
  }

  String _firstCurrencyCode(List<TransactionRead> transactions) {
    for (final transaction in transactions) {
      for (final split in transaction.attributes.transactions) {
        if (split.type == TransactionTypeProperty.withdrawal &&
            matches(split) &&
            split.currencyCode != null) {
          return split.currencyCode!;
        }
      }
    }
    return '';
  }
}
