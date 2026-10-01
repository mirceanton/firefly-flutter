import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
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
import '../../../core/widgets/async_value_view.dart';
import '../application/transactions_providers.dart';
import '../domain/transaction_display.dart';

class TransactionDetailScreen extends ConsumerWidget {
  const TransactionDetailScreen({super.key, required this.transactionId});

  final String transactionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionAsync = ref.watch(transactionByIdProvider(transactionId));

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: 'Edit',
            onPressed: () => context.push('/transactions/$transactionId/edit'),
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            tooltip: 'Delete',
            onPressed: () => _delete(context, ref),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: AsyncValueView(
        value: transactionAsync,
        onRetry: () => ref.invalidate(transactionByIdProvider(transactionId)),
        data: (transaction) => _DetailBody(transaction: transaction),
      ),
    );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete transaction?'),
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
      await ref
          .read(transactionsApiProvider)
          .deleteTransaction(id: transactionId);
      ref.read(ledgerRevisionProvider.notifier).bump();
      if (context.mounted) context.go('/transactions');
    } on DioException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FireflyException.fromDioException(e).message)),
        );
      }
    }
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.transaction});

  final TransactionRead transaction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final split = primarySplit(transaction);
    final isSplit = isSplitTransaction(transaction);
    final amount = isSplit
        ? totalSignedAmount(transaction)
        : signedAmount(split);
    final money = Money(amount, split.currencyCode ?? '');
    final color = transactionColor(context, split);
    final tint = _tintFor(colors, split);
    final allTags = <String>{
      for (final s in transaction.attributes.transactions) ...?s.tags,
    };

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      children: [
        Center(
          child: Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
                child: Icon(
                  isSplit ? Icons.call_split : transactionIcon(split),
                  color: color,
                  size: 28,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                money.format(showSign: true),
                style: Theme.of(
                  context,
                ).textTheme.displayMedium?.copyWith(fontSize: 30, color: color),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                transactionTitle(transaction),
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        _DetailRow(
          label: 'Date',
          value: DateFormat.yMMMMd().add_jm().format(split.date.toLocal()),
        ),
        const SizedBox(height: AppSpacing.lg),
        _DetailRow(label: 'From', value: split.sourceName ?? '—'),
        const SizedBox(height: AppSpacing.lg),
        _DetailRow(label: 'To', value: split.destinationName ?? '—'),
        if (!isSplit && split.categoryName != null) ...[
          const SizedBox(height: AppSpacing.lg),
          _DetailRow(label: 'Category', value: split.categoryName!),
        ],
        if (!isSplit && split.notes != null && split.notes!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          _DetailRow(label: 'Notes', value: split.notes!),
        ],
        if (isSplit) ...[
          const SizedBox(height: AppSpacing.xxl),
          Text('SPLITS', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.md),
          for (final s in transaction.attributes.transactions)
            _SplitRow(split: s),
        ],
        if (allTags.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final tag in allTags)
                Chip(label: Text(tag), visualDensity: VisualDensity.compact),
            ],
          ),
        ],
      ],
    );
  }

  Color _tintFor(FireflyColors colors, TransactionSplit split) {
    if (split.type == TransactionTypeProperty.withdrawal) {
      return colors.expenseTint;
    }
    if (split.type == TransactionTypeProperty.deposit) return colors.incomeTint;
    if (split.type == TransactionTypeProperty.transfer) {
      return colors.transferTint;
    }
    return colors.surface2;
  }
}

class _SplitRow extends StatelessWidget {
  const _SplitRow({required this.split});

  final TransactionSplit split;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final money = Money(signedAmount(split), split.currencyCode ?? '');
    final description = split.description.trim();
    final hasDescription = description.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasDescription
                      ? description
                      : (split.categoryName ?? counterpartyName(split)),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                if (hasDescription && split.categoryName != null)
                  Text(
                    split.categoryName!,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
          Text(
            money.format(showSign: true),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
              color: colors.text,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.6,
            color: colors.text.withValues(alpha: 0.55),
          ),
        ),
        const SizedBox(height: 4),
        Text(value, style: Theme.of(context).textTheme.bodyLarge),
      ],
    );
  }
}
