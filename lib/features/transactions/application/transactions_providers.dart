import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/providers/ledger_revision_provider.dart';
import '../domain/transaction_filter.dart';

const _pageSize = 50;

final transactionByIdProvider = FutureProvider.autoDispose
    .family<TransactionRead, String>((ref, id) async {
      try {
        final response = await ref
            .watch(transactionsApiProvider)
            .getTransaction(id: id);
        final data = response.data?.data;
        if (data == null) {
          throw FireflyException('Transaction not found.', statusCode: 404);
        }
        return data;
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

final transactionFilterProvider =
    NotifierProvider<TransactionFilterNotifier, TransactionFilter>(
      TransactionFilterNotifier.new,
    );

class TransactionFilterNotifier extends Notifier<TransactionFilter> {
  @override
  TransactionFilter build() => TransactionFilter.empty;

  void set(TransactionFilter filter) => state = filter;

  void clear() => state = TransactionFilter.empty;
}

class TransactionsPage {
  const TransactionsPage({
    required this.items,
    required this.page,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  final List<TransactionRead> items;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;

  TransactionsPage copyWith({
    List<TransactionRead>? items,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return TransactionsPage(
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

final transactionsListProvider =
    AsyncNotifierProvider.autoDispose<
      TransactionsListNotifier,
      TransactionsPage
    >(TransactionsListNotifier.new);

class TransactionsListNotifier extends AsyncNotifier<TransactionsPage> {
  @override
  Future<TransactionsPage> build() async {
    ref.watch(ledgerRevisionProvider);
    final filter = ref.watch(transactionFilterProvider);
    return _fetchPage(filter, page: 1);
  }

  Future<TransactionsPage> _fetchPage(
    TransactionFilter filter, {
    required int page,
  }) async {
    try {
      final query = filter.toSearchQuery();
      final TransactionArray? data;
      if (query == null) {
        final response = await ref
            .read(transactionsApiProvider)
            .listTransaction(page: page, limit: _pageSize);
        data = response.data;
      } else {
        final response = await ref
            .read(searchApiProvider)
            .searchTransactions(query: query, page: page, limit: _pageSize);
        data = response.data;
      }
      final items = data?.data.toList() ?? const <TransactionRead>[];
      final totalPages = data?.meta.pagination?.totalPages ?? page;
      return TransactionsPage(
        items: items,
        page: page,
        hasMore: page < totalPages,
      );
    } on DioException catch (e) {
      throw FireflyException.fromDioException(e);
    }
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.isLoadingMore) return;
    state = AsyncData(current.copyWith(isLoadingMore: true));
    try {
      final next = await _fetchPage(
        ref.read(transactionFilterProvider),
        page: current.page + 1,
      );
      state = AsyncData(
        current.copyWith(
          items: [...current.items, ...next.items],
          page: next.page,
          hasMore: next.hasMore,
          isLoadingMore: false,
        ),
      );
    } catch (_) {
      state = AsyncData(current.copyWith(isLoadingMore: false));
    }
  }
}
