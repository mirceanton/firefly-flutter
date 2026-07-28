import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/offline/offline_queue_storage.dart';
import '../../../core/storage/dashboard_settings_storage.dart';
import '../../../core/utils/date_period.dart';

export '../../../core/storage/dashboard_settings_storage.dart'
    show DashboardSettings, InvestmentFilterType;
export '../../../core/utils/date_period.dart' show DatePeriod;

/// All active asset accounts, sorted the way Firefly returns them (its own
/// user-configured order).
final assetAccountsProvider = FutureProvider.autoDispose<List<AccountRead>>((
  ref,
) async {
  final api = ref.watch(accountsApiProvider);
  try {
    final response = await api.listAccount(type: AccountTypeFilter.asset);
    final accounts = response.data?.data.toList() ?? [];
    accounts.sort((a, b) {
      final orderA = a.attributes.order ?? 0;
      final orderB = b.attributes.order ?? 0;
      return orderA.compareTo(orderB);
    });
    return accounts;
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});

/// Net worth grouped by currency, since Firefly accounts may not all share
/// one currency and this app doesn't do cross-currency conversion (out of
/// scope for v1 per PLAN.md).
class CurrencyTotal {
  const CurrencyTotal(this.currencyCode, this.total);

  final String currencyCode;
  final double total;
}

final netWorthByCurrencyProvider = Provider.autoDispose<List<CurrencyTotal>>((
  ref,
) {
  final accounts = ref.watch(assetAccountsProvider).value ?? [];
  final totals = <String, double>{};
  for (final account in accounts) {
    final code = account.attributes.currencyCode ?? '';
    final balance =
        double.tryParse(account.attributes.currentBalance ?? '') ?? 0;
    totals[code] = (totals[code] ?? 0) + balance;
  }
  return [
    for (final entry in totals.entries) CurrencyTotal(entry.key, entry.value),
  ];
});

/// User-configurable dashboard preferences (period shown, investments
/// category/tag), persisted to local storage.
final dashboardSettingsProvider =
    AsyncNotifierProvider<DashboardSettingsNotifier, DashboardSettings>(
      DashboardSettingsNotifier.new,
    );

class DashboardSettingsNotifier extends AsyncNotifier<DashboardSettings> {
  @override
  Future<DashboardSettings> build() async {
    final prefs = await ref.watch(sharedPreferencesProvider.future);
    return DashboardSettingsStorage(prefs).read();
  }

  Future<void> setPeriod(DatePeriod period) async {
    final current = state.value ?? const DashboardSettings();
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await DashboardSettingsStorage(prefs).savePeriod(period);
    state = AsyncData(current.copyWith(period: period));
  }

  Future<void> setInvestmentFilter({
    InvestmentFilterType? type,
    String? value,
  }) async {
    final current = state.value ?? const DashboardSettings();
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await DashboardSettingsStorage(
      prefs,
    ).saveInvestmentFilter(type: type, value: value);
    state = AsyncData(
      DashboardSettings(
        period: current.period,
        investmentFilterType: type,
        investmentFilterValue: (value != null && value.isNotEmpty)
            ? value
            : null,
      ),
    );
  }
}

/// Sum of the selected period's withdrawal amounts, grouped by currency —
/// the dashboard hero's "spend" page.
final dashboardExpenseTotalProvider =
    FutureProvider.autoDispose<List<CurrencyTotal>>((ref) async {
      final settings = await ref.watch(dashboardSettingsProvider.future);
      final range = settings.period.range();
      try {
        final response = await ref
            .watch(insightApiProvider)
            .insightExpenseTotal(
              start: range.start.toDate(),
              end: range.end.toDate(),
            );
        final totals = <String, double>{};
        for (final e in response.data ?? const <InsightTotalEntry>[]) {
          final code = e.currencyCode ?? '';
          totals[code] = (totals[code] ?? 0) + (e.differenceFloat ?? 0).abs();
        }
        return [
          for (final entry in totals.entries)
            CurrencyTotal(entry.key, entry.value),
        ];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

/// Sum of the selected period's deposit amounts, grouped by currency — the
/// dashboard hero's "income" page.
final dashboardIncomeTotalProvider =
    FutureProvider.autoDispose<List<CurrencyTotal>>((ref) async {
      final settings = await ref.watch(dashboardSettingsProvider.future);
      final range = settings.period.range();
      try {
        final response = await ref
            .watch(insightApiProvider)
            .insightIncomeTotal(
              start: range.start.toDate(),
              end: range.end.toDate(),
            );
        final totals = <String, double>{};
        for (final e in response.data ?? const <InsightTotalEntry>[]) {
          final code = e.currencyCode ?? '';
          totals[code] = (totals[code] ?? 0) + (e.differenceFloat ?? 0).abs();
        }
        return [
          for (final entry in totals.entries)
            CurrencyTotal(entry.key, entry.value),
        ];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

/// Sum of the selected period's spend matching the configured
/// investments/savings category or tag — the dashboard hero's third page.
/// Empty when the filter isn't configured yet or nothing matched.
final dashboardInvestmentsTotalProvider =
    FutureProvider.autoDispose<List<CurrencyTotal>>((ref) async {
      final settings = await ref.watch(dashboardSettingsProvider.future);
      final type = settings.investmentFilterType;
      final value = settings.investmentFilterValue;
      if (type == null || value == null || value.isEmpty) return const [];

      final range = settings.period.range();
      final api = ref.watch(insightApiProvider);
      try {
        final response = type == InvestmentFilterType.tag
            ? await api.insightExpenseTag(
                start: range.start.toDate(),
                end: range.end.toDate(),
              )
            : await api.insightExpenseCategory(
                start: range.start.toDate(),
                end: range.end.toDate(),
              );
        final match = (response.data ?? const <InsightGroupEntry>[])
            .firstWhereOrNull((e) => e.name == value);
        if (match == null) return const [];
        return [
          CurrencyTotal(
            match.currencyCode ?? '',
            (match.differenceFloat ?? 0).abs(),
          ),
        ];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

/// Last few transactions across all accounts, for the dashboard's "Recent
/// activity" section.
final recentTransactionsProvider =
    FutureProvider.autoDispose<List<TransactionRead>>((ref) async {
      try {
        final response = await ref
            .watch(transactionsApiProvider)
            .listTransaction(page: 1, limit: 4);
        return response.data?.data.toList() ?? [];
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });
