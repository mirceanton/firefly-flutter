import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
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

final accountTransactionsProvider = FutureProvider.autoDispose
    .family<List<TransactionRead>, String>((ref, id) async {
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
/// series we actually want but can't be filtered to one account, so this
/// fetches all asset accounts and picks out the one matching by name.
final accountBalanceHistoryProvider = FutureProvider.autoDispose
    .family<List<BalancePoint>, String>((ref, id) async {
      final client = ref.watch(fireflyApiClientProvider);
      final account = await ref.watch(accountByIdProvider(id).future);
      final range = ref.watch(accountDetailPeriodProvider).range();
      try {
        final response = await client.dio.get<List<dynamic>>(
          '/v1/chart/account/overview',
          queryParameters: {
            'start': range.start.toDate().toString(),
            'end': range.end.toDate().toString(),
            'preselected': 'assets',
            // Without this Firefly picks a bucket size itself (often ~1M
            // for anything over a few weeks), which can collapse a short
            // selected range down to 0-1 points. Forcing daily buckets
            // keeps the trend meaningful across every period option.
            'period': '1D',
          },
          // Bypassing the generated method (see comment above) also bypasses
          // the request metadata BearerAuthInterceptor keys off of — without
          // this, the call goes out unauthenticated and Firefly redirects it
          // to /login.
          options: Options(
            extra: {
              'secure': [
                {
                  'type': 'http',
                  'scheme': 'bearer',
                  'name': 'local_bearer_auth',
                },
              ],
            },
          ),
        );
        final datasets = (response.data ?? const [])
            .cast<Map<String, dynamic>>();
        final dataset = datasets.firstWhere(
          (d) => d['label'] == account.attributes.name,
          orElse: () => const {},
        );
        final entries = dataset['entries'];
        if (entries is! Map) return const [];
        final points = [
          for (final entry in entries.entries)
            BalancePoint(
              DateTime.parse(entry.key as String),
              double.tryParse(entry.value.toString()) ?? 0,
            ),
        ]..sort((a, b) => a.date.compareTo(b.date));
        return points;
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });
