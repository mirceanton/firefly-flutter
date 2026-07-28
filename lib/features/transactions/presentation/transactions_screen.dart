import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/offline_queue_entry.dart';
import '../../../core/widgets/async_value_view.dart';
import '../application/transactions_providers.dart';
import '../domain/transaction_display.dart';
import 'offline_queue_sheet.dart';
import 'transaction_filter_sheet.dart';
import 'transaction_tile.dart';

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >
        _scrollController.position.maxScrollExtent - 400) {
      ref.read(transactionsListProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final pageAsync = ref.watch(transactionsListProvider);
    final filterActive = !ref.watch(transactionFilterProvider).isEmpty;
    final queueEntries = ref.watch(offlineQueueProvider).value ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        actions: [
          IconButton(
            tooltip: 'Filter',
            onPressed: () => showTransactionFilterSheet(context, ref),
            icon: Badge(
              isLabelVisible: filterActive,
              child: const Icon(Icons.filter_list),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'transactions-add-transaction',
        onPressed: () => context.push('/transactions/new'),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (queueEntries.isNotEmpty)
            _OfflineQueueBanner(entries: queueEntries),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.refresh(transactionsListProvider.future),
              child: AsyncValueView(
                value: pageAsync,
                onRetry: () => ref.invalidate(transactionsListProvider),
                data: (page) {
                  if (page.items.isEmpty) {
                    return ListView(
                      children: [
                        const SizedBox(height: 120),
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 48,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: Text(
                            filterActive
                                ? 'No transactions match your filters.'
                                : 'No transactions yet.',
                          ),
                        ),
                      ],
                    );
                  }
                  return ListView.builder(
                    controller: _scrollController,
                    itemCount: page.items.length + 1,
                    itemBuilder: (context, index) {
                      if (index == page.items.length) {
                        if (!page.hasMore) return const SizedBox(height: 24);
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 24),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      final transaction = page.items[index];
                      final date = primarySplit(transaction).date;
                      final showHeader =
                          index == 0 ||
                          !_isSameDay(
                            date,
                            primarySplit(page.items[index - 1]).date,
                          );
                      final tile = TransactionTile(transaction: transaction);
                      if (!showHeader) return tile;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                            child: Text(
                              _formatHeader(date),
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                            ),
                          ),
                          tile,
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _formatHeader(DateTime date) {
    // Dart normalizes a parsed ISO date with a non-zero offset (what the API
    // returns) to UTC internally, so this must convert to local before
    // comparing against DateTime.now() or "today" drifts by the server's
    // UTC offset.
    final local = date.toLocal();
    final now = DateTime.now();
    if (_isSameDay(local, now)) return 'Today';
    final yesterday = now.subtract(const Duration(days: 1));
    if (_isSameDay(local, yesterday)) return 'Yesterday';
    return DateFormat.yMMMMd().format(local);
  }
}

class _OfflineQueueBanner extends StatelessWidget {
  const _OfflineQueueBanner({required this.entries});

  final List<OfflineQueueEntry> entries;

  @override
  Widget build(BuildContext context) {
    final failedCount = entries.where((e) => e.isFailed).length;
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: failedCount > 0
          ? colorScheme.errorContainer
          : colorScheme.secondaryContainer,
      child: InkWell(
        onTap: () => showOfflineQueueSheet(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(
                failedCount > 0
                    ? Icons.error_outline
                    : Icons.cloud_off_outlined,
                size: 20,
                color: failedCount > 0
                    ? colorScheme.onErrorContainer
                    : colorScheme.onSecondaryContainer,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  failedCount > 0
                      ? '${entries.length} waiting to sync ($failedCount failed) · tap for details'
                      : '${entries.length} transaction${entries.length == 1 ? '' : 's'} waiting to sync',
                  style: TextStyle(
                    color: failedCount > 0
                        ? colorScheme.onErrorContainer
                        : colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: failedCount > 0
                    ? colorScheme.onErrorContainer
                    : colorScheme.onSecondaryContainer,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
