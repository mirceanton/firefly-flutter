import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/date_period.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/period_dropdown.dart';
import '../../categories/application/categories_providers.dart';
import '../../categories/presentation/category_form_sheet.dart';
import '../../tags/application/tags_providers.dart';
import '../../tags/presentation/tag_form_sheet.dart';
import '../../transactions/presentation/date_grouped_transaction_list.dart';
import '../application/organize_detail_providers.dart';
import '../domain/spending_bucket.dart';
import 'item_icon_badge.dart';
import 'spending_bar_chart.dart';

enum OrganizeItemType { category, tag, uncategorized }

enum _DetailAction { edit, delete }

/// Routes to the category-, tag-, or uncategorized-specific body — all
/// three share the same layout (period-scoped spending chart +
/// date-grouped transaction list) via [_OrganizeDetailScaffold], differing
/// only in how they fetch the item and its transactions, and how a
/// matching split is identified. For [OrganizeItemType.uncategorized],
/// [identifier] is 'income' or 'expense' (which direction's uncategorized
/// total was tapped on Reports).
class OrganizeItemDetailScreen extends StatelessWidget {
  const OrganizeItemDetailScreen({
    super.key,
    required this.type,
    required this.identifier,
  });

  final OrganizeItemType type;
  final String identifier;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case OrganizeItemType.category:
        return _CategoryDetailScreen(categoryId: identifier);
      case OrganizeItemType.tag:
        return _TagDetailScreen(tagName: identifier);
      case OrganizeItemType.uncategorized:
        return _UncategorizedDetailScreen(
          transactionType: identifier == 'income'
              ? TransactionTypeProperty.deposit
              : TransactionTypeProperty.withdrawal,
        );
    }
  }
}

class _CategoryDetailScreen extends ConsumerWidget {
  const _CategoryDetailScreen({required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoryAsync = ref.watch(categoryByIdProvider(categoryId));
    final transactionsAsync = ref.watch(
      categoryTransactionsProvider(categoryId),
    );
    final category = categoryAsync.value;

    return _OrganizeDetailScaffold(
      title: category?.attributes.name ?? 'Category',
      iconType: AttachableType.category,
      iconModelId: categoryId,
      iconFallback: Icons.folder_outlined,
      iconTint: context.colors.income,
      iconTintBg: context.colors.incomeTint,
      transactionsAsync: transactionsAsync,
      matches: (split) => split.categoryId == categoryId,
      emptyLabel: 'No transactions for this category in this period.',
      onRefresh: () async {
        ref.invalidate(categoryByIdProvider(categoryId));
        ref.invalidate(categoryTransactionsProvider(categoryId));
      },
      onEdit: category == null
          ? null
          : () async {
              await showCategoryFormSheet(context, editing: category);
              ref.invalidate(categoryByIdProvider(categoryId));
              ref.invalidate(categoryTransactionsProvider(categoryId));
            },
      onDelete: category == null ? null : () => _delete(context, ref, category),
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    CategoryRead category,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete "${category.attributes.name}"?'),
        content: const Text(
          'Transactions using this category will become uncategorized. This cannot be undone.',
        ),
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
      await ref.read(categoriesApiProvider).deleteCategory(id: category.id);
      ref.invalidate(categoriesListProvider);
      if (context.mounted) context.go('/organize');
    } on DioException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FireflyException.fromDioException(e).message)),
        );
      }
    }
  }
}

class _TagDetailScreen extends ConsumerWidget {
  const _TagDetailScreen({required this.tagName});

  final String tagName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagAsync = ref.watch(tagByNameProvider(tagName));
    final transactionsAsync = ref.watch(tagTransactionsProvider(tagName));
    final tag = tagAsync.value;

    return _OrganizeDetailScaffold(
      title: tag?.attributes.tag ?? 'Tag',
      iconType: AttachableType.tag,
      iconModelId: tag?.id,
      iconFallback: Icons.label_outline,
      iconTint: context.colors.transfer,
      iconTintBg: context.colors.transferTint,
      transactionsAsync: transactionsAsync,
      matches: (split) => split.tags?.contains(tagName) ?? false,
      emptyLabel: 'No transactions for this tag in this period.',
      onRefresh: () async {
        ref.invalidate(tagByNameProvider(tagName));
        ref.invalidate(tagTransactionsProvider(tagName));
      },
      onEdit: tag == null
          ? null
          : () async {
              await showTagFormSheet(context, editing: tag);
              ref.invalidate(tagByNameProvider(tagName));
              ref.invalidate(tagTransactionsProvider(tagName));
            },
      onDelete: tag == null ? null : () => _delete(context, ref, tag),
    );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref, TagRead tag) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete "${tag.attributes.tag}"?'),
        content: const Text(
          'It will be removed from any transactions using it. This cannot be undone.',
        ),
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
      await ref.read(tagsApiProvider).deleteTag(tag: tag.attributes.tag);
      ref.invalidate(tagsListProvider);
      if (context.mounted) context.go('/organize');
    } on DioException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FireflyException.fromDioException(e).message)),
        );
      }
    }
  }
}

/// There's no category/tag to edit, delete, or show an icon for here — just
/// the period-scoped chart + transaction list for whichever splits have no
/// category at all.
class _UncategorizedDetailScreen extends ConsumerWidget {
  const _UncategorizedDetailScreen({required this.transactionType});

  final TransactionTypeProperty transactionType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(
      uncategorizedTransactionsProvider(transactionType),
    );

    return _OrganizeDetailScaffold(
      title: 'Uncategorized',
      iconType: AttachableType.category,
      iconModelId: null,
      iconFallback: Icons.folder_off_outlined,
      iconTint: Colors.transparent,
      iconTintBg: Colors.transparent,
      transactionsAsync: transactionsAsync,
      matches: (split) =>
          split.type == transactionType && split.categoryId == null,
      emptyLabel: 'No uncategorized transactions in this period.',
      onRefresh: () async =>
          ref.invalidate(uncategorizedTransactionsProvider(transactionType)),
      onEdit: null,
      onDelete: null,
    );
  }
}

class _OrganizeDetailScaffold extends ConsumerWidget {
  const _OrganizeDetailScaffold({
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
            PopupMenuButton<_DetailAction>(
              tooltip: 'More',
              onSelected: (action) {
                switch (action) {
                  case _DetailAction.edit:
                    onEdit?.call();
                  case _DetailAction.delete:
                    onDelete?.call();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: _DetailAction.edit,
                  enabled: onEdit != null,
                  child: const Text('Edit'),
                ),
                PopupMenuItem(
                  value: _DetailAction.delete,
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
