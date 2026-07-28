import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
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
        title: const Text('Transaction'),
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
      ref.invalidate(transactionsListProvider);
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
    final split = primarySplit(transaction);
    final isSplit = isSplitTransaction(transaction);
    final amount = isSplit
        ? totalSignedAmount(transaction)
        : signedAmount(split);
    final money = Money(amount, split.currencyCode ?? '');
    final color = transactionColor(context, split);
    final allTags = <String>{
      for (final s in transaction.attributes.transactions) ...?s.tags,
    };

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(
          child: Column(
            children: [
              Icon(
                isSplit ? Icons.call_split : transactionIcon(split),
                color: color,
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                money.format(showSign: true),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                transactionTitle(transaction),
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Card(
          child: Column(
            children: [
              _Row(
                icon: Icons.event_outlined,
                label: 'Date',
                value: DateFormat.yMMMMd().add_jm().format(
                  split.date.toLocal(),
                ),
              ),
              const Divider(height: 1),
              _Row(
                icon: Icons.north_east,
                label: 'From',
                value: split.sourceName ?? '—',
              ),
              const Divider(height: 1),
              _Row(
                icon: Icons.south_west,
                label: 'To',
                value: split.destinationName ?? '—',
              ),
              if (!isSplit && split.categoryName != null) ...[
                const Divider(height: 1),
                _Row(
                  icon: Icons.category_outlined,
                  label: 'Category',
                  value: split.categoryName!,
                ),
              ],
              if (!isSplit &&
                  split.notes != null &&
                  split.notes!.isNotEmpty) ...[
                const Divider(height: 1),
                _Row(
                  icon: Icons.notes_outlined,
                  label: 'Notes',
                  value: split.notes!,
                ),
              ],
            ],
          ),
        ),
        if (isSplit) ...[
          const SizedBox(height: 24),
          Text('Splits', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                for (
                  var i = 0;
                  i < transaction.attributes.transactions.length;
                  i++
                ) ...[
                  if (i > 0) const Divider(height: 1),
                  _SplitRow(split: transaction.attributes.transactions[i]),
                ],
              ],
            ),
          ),
        ],
        if (allTags.isNotEmpty) ...[
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final tag in allTags) Chip(label: Text(tag))],
          ),
        ],
      ],
    );
  }
}

class _SplitRow extends StatelessWidget {
  const _SplitRow({required this.split});

  final TransactionSplit split;

  @override
  Widget build(BuildContext context) {
    final money = Money(signedAmount(split), split.currencyCode ?? '');
    return ListTile(
      title: Text(split.description),
      subtitle: split.categoryName != null ? Text(split.categoryName!) : null,
      trailing: Text(
        money.format(showSign: true),
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label, style: Theme.of(context).textTheme.bodySmall),
      subtitle: Text(value, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}
