import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/providers/ledger_revision_provider.dart';
import '../../../core/utils/date_period.dart';
import '../domain/spending_bucket.dart';

/// Shared across whichever category/tag is currently being viewed — mirrors
/// Account detail's own period provider.
final organizeDetailPeriodProvider =
    NotifierProvider<OrganizeDetailPeriodNotifier, DatePeriod>(
      OrganizeDetailPeriodNotifier.new,
    );

class OrganizeDetailPeriodNotifier extends Notifier<DatePeriod> {
  @override
  DatePeriod build() => DatePeriod.last30Days;

  void set(DatePeriod period) => state = period;
}

final organizeDetailBucketProvider =
    NotifierProvider<OrganizeDetailBucketNotifier, SpendingBucket>(
      OrganizeDetailBucketNotifier.new,
    );

class OrganizeDetailBucketNotifier extends Notifier<SpendingBucket> {
  @override
  SpendingBucket build() => SpendingBucket.day;

  void set(SpendingBucket bucket) => state = bucket;
}

final categoryByIdProvider = FutureProvider.autoDispose
    .family<CategoryRead, String>((ref, id) async {
      try {
        final response = await ref
            .watch(categoriesApiProvider)
            .getCategory(id: id);
        final data = response.data?.data;
        if (data == null) {
          throw FireflyException('Category not found.', statusCode: 404);
        }
        return data;
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

final tagByNameProvider = FutureProvider.autoDispose.family<TagRead, String>((
  ref,
  tag,
) async {
  try {
    final response = await ref.watch(tagsApiProvider).getTag(tag: tag);
    final data = response.data?.data;
    if (data == null) {
      throw FireflyException('Tag not found.', statusCode: 404);
    }
    return data;
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});

final categoryTransactionsProvider = FutureProvider.autoDispose
    .family<List<TransactionRead>, String>((ref, id) async {
      ref.watch(ledgerRevisionProvider);
      final range = ref.watch(organizeDetailPeriodProvider).range();
      try {
        final response = await ref
            .watch(categoriesApiProvider)
            .listTransactionByCategory(
              id: id,
              start: range.start.toDate(),
              end: range.end.toDate(),
              limit: 200,
            );
        return response.data?.data.toList() ?? [];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

final tagTransactionsProvider = FutureProvider.autoDispose
    .family<List<TransactionRead>, String>((ref, tag) async {
      ref.watch(ledgerRevisionProvider);
      final range = ref.watch(organizeDetailPeriodProvider).range();
      try {
        final response = await ref
            .watch(tagsApiProvider)
            .listTransactionByTag(
              tag: tag,
              start: range.start.toDate(),
              end: range.end.toDate(),
              limit: 200,
            );
        return response.data?.data.toList() ?? [];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

/// There's no dedicated Firefly endpoint for "transactions with no
/// category" — unlike categoryTransactionsProvider/tagTransactionsProvider
/// above, this fetches the plain (type-filtered) transaction list for the
/// period and picks out groups with a matching uncategorized split
/// client-side, the same way the "Uncategorized" breakdown total itself is
/// synthesized (see _categoryEntriesWithUncategorized in reports_providers).
final uncategorizedTransactionsProvider = FutureProvider.autoDispose
    .family<List<TransactionRead>, TransactionTypeProperty>((
      ref,
      transactionType,
    ) async {
      ref.watch(ledgerRevisionProvider);
      final range = ref.watch(organizeDetailPeriodProvider).range();
      final typeFilter = transactionType == TransactionTypeProperty.deposit
          ? TransactionTypeFilter.deposit
          : TransactionTypeFilter.withdrawal;
      try {
        final response = await ref
            .watch(transactionsApiProvider)
            .listTransaction(
              start: range.start.toDate(),
              end: range.end.toDate(),
              type: typeFilter,
              limit: 200,
            );
        final all = response.data?.data.toList() ?? [];
        return all
            .where(
              (t) => t.attributes.transactions.any(
                (s) => s.type == transactionType && s.categoryId == null,
              ),
            )
            .toList();
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });
