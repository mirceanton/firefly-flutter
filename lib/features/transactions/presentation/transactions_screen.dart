import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/offline_queue_entry.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/section_kicker.dart';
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
  late final TextEditingController _searchController;
  Timer? _searchDebounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _searchController = TextEditingController(
      text: ref.read(transactionFilterProvider).searchText ?? '',
    );
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >
        _scrollController.position.maxScrollExtent - 400) {
      ref.read(transactionsListProvider.notifier).loadMore();
    }
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      final current = ref.read(transactionFilterProvider);
      ref
          .read(transactionFilterProvider.notifier)
          .set(current.copyWith(searchText: () => value));
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final pageAsync = ref.watch(transactionsListProvider);
    final filter = ref.watch(transactionFilterProvider);
    final queueEntries = ref.watch(offlineQueueProvider).value ?? const [];

    ref.listen(transactionFilterProvider, (previous, next) {
      if (next.searchText != _searchController.text &&
          next.searchText != previous?.searchText) {
        _searchController.text = next.searchText ?? '';
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                0,
              ),
              child: SectionKicker(
                'Transactions',
                trailing: OutlinedButton.icon(
                  onPressed: () => context.push('/transactions/new'),
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Add'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: _onSearchChanged,
                      decoration: InputDecoration(
                        hintText: 'Search transactions',
                        prefixIcon: Icon(
                          Icons.search,
                          color: colors.text.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Container(
                    decoration: BoxDecoration(
                      color: colors.surface,
                      border: Border.all(color: colors.divider),
                      borderRadius: AppRadius.mediumBorder,
                    ),
                    child: IconButton(
                      tooltip: 'Filter',
                      onPressed: () => showTransactionFilterSheet(context, ref),
                      icon: Badge(
                        isLabelVisible: filter.hasStructuredFilters,
                        child: const Icon(Icons.filter_list),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (queueEntries.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.md),
                child: _OfflineQueueBanner(entries: queueEntries),
              ),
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
                            color: colors.text.withValues(alpha: 0.35),
                          ),
                          const SizedBox(height: 12),
                          Center(
                            child: Text(
                              filter.isEmpty
                                  ? 'No transactions yet.'
                                  : 'No transactions match your filters.',
                            ),
                          ),
                        ],
                      );
                    }
                    return ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.md,
                        AppSpacing.lg,
                        AppSpacing.xxl,
                      ),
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
                              padding: const EdgeInsets.fromLTRB(0, 12, 0, 8),
                              child: Text(
                                _formatHeader(date).toUpperCase(),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.6,
                                  color: colors.text.withValues(alpha: 0.55),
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
    final colors = context.colors;
    final tint = failedCount > 0 ? colors.expenseTint : colors.transferTint;
    final ink = failedCount > 0 ? colors.expense : colors.transfer;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Material(
        color: tint,
        borderRadius: AppRadius.mediumBorder,
        child: InkWell(
          borderRadius: AppRadius.mediumBorder,
          onTap: () => showOfflineQueueSheet(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                Icon(
                  failedCount > 0
                      ? Icons.error_outline
                      : Icons.cloud_off_outlined,
                  size: 20,
                  color: ink,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    failedCount > 0
                        ? '${entries.length} waiting to sync ($failedCount failed) · tap for details'
                        : '${entries.length} transaction${entries.length == 1 ? '' : 's'} waiting to sync',
                    style: TextStyle(color: ink),
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: ink),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
