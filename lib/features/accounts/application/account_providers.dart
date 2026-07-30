import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/account_overview_chart.dart';
import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/providers/ledger_revision_provider.dart';
import '../../../core/utils/date_period.dart';
import '../domain/balance_point.dart';

/// The selected time window for the account detail screen's balance chart
/// and transaction list — shared across whichever account is currently
/// being viewed, so it's remembered like Reports' period is.
final accountDetailPeriodProvider =
    NotifierProvider<AccountDetailPeriodNotifier, DatePeriod>(
      AccountDetailPeriodNotifier.new,
    );

class AccountDetailPeriodNotifier extends Notifier<DatePeriod> {
  @override
  DatePeriod build() => DatePeriod.last30Days;

  void set(DatePeriod period) => state = period;
}

final accountByIdProvider = FutureProvider.autoDispose
    .family<AccountRead, String>((ref, id) async {
      ref.watch(ledgerRevisionProvider);
      try {
        final response = await ref
            .watch(accountsApiProvider)
            .getAccount(id: id);
        final data = response.data?.data;
        if (data == null) {
          throw FireflyException('Account not found.', statusCode: 404);
        }
        return data;
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

/// Every account of the given type — the Accounts browse page's Asset /
/// Expense / Revenue switch.
final accountsByTypeProvider = FutureProvider.autoDispose
    .family<List<AccountRead>, AccountTypeFilter>((ref, type) async {
      ref.watch(ledgerRevisionProvider);
      try {
        final response = await ref
            .watch(accountsApiProvider)
            .listAccount(type: type);
        return response.data?.data.toList() ?? [];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

final accountTransactionsProvider = FutureProvider.autoDispose
    .family<List<TransactionRead>, String>((ref, id) async {
      ref.watch(ledgerRevisionProvider);
      final range = ref.watch(accountDetailPeriodProvider).range();
      try {
        final response = await ref
            .watch(accountsApiProvider)
            .listTransactionByAccount(
              id: id,
              limit: 100,
              start: range.start.toDate(),
              end: range.end.toDate(),
            );
        return response.data?.data.toList() ?? [];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

/// Firefly's OpenAPI spec models each chart entry only as `{"key": string}`
/// — it has no way to statically express "one arbitrary date key mapped to
/// a numeric value", so the generated client silently drops the value half
/// of every point (see openapi/firefly-iii-v1.yaml's ChartDataPoint schema;
/// the real wire shape is `"entries": {"2026-01-01T...": "123.45", ...}`).
/// This calls the endpoint through the raw Dio instance instead and parses
/// the real response shape by hand.
///
/// Uses `/v1/chart/account/overview` rather than `/v1/chart/balance/balance`
/// — the latter accepts an `accounts[]` filter but reports earned-vs-spent
/// per period, not a running balance. The overview endpoint has the balance
/// series we actually want, scoped to exactly this account via
/// [fetchAccountOverviewDataset]'s `accounts[]` query param — unlike
/// `preselected=assets` (used by [fetchAccountOverviewDatasets], the
/// all-asset-accounts variant used elsewhere), `accounts[]` works
/// regardless of the account's type, so this also covers expense and
/// revenue accounts, not just asset ones.
final accountBalanceHistoryProvider = FutureProvider.autoDispose
    .family<List<BalancePoint>, String>((ref, id) async {
      ref.watch(ledgerRevisionProvider);
      final client = ref.watch(fireflyApiClientProvider);
      final range = ref.watch(accountDetailPeriodProvider).range();
      try {
        final dataset = await fetchAccountOverviewDataset(
          client.dio,
          range,
          id,
        );
        if (dataset == null) return [];
        return [
          for (final entry in parseAccountOverviewEntries(dataset))
            BalancePoint(entry.key, entry.value),
        ];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });
