import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/account_overview_chart.dart';
import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/providers/ledger_revision_provider.dart';
import '../../../core/utils/date_period.dart';
import '../../accounts/domain/balance_point.dart';

export '../../../core/utils/date_period.dart' show DatePeriod;

final reportPeriodProvider = NotifierProvider<ReportPeriodNotifier, DatePeriod>(
  ReportPeriodNotifier.new,
);

class ReportPeriodNotifier extends Notifier<DatePeriod> {
  @override
  DatePeriod build() => DatePeriod.monthToDate;

  void set(DatePeriod period) => state = period;
}

/// Which half of the ledger the breakdown pie chart/list below the net
/// worth trend currently focuses on — tapped from the income/expense row.
enum ReportsFocus { income, expense }

final reportsFocusProvider =
    NotifierProvider<ReportsFocusNotifier, ReportsFocus>(
      ReportsFocusNotifier.new,
    );

class ReportsFocusNotifier extends Notifier<ReportsFocus> {
  @override
  ReportsFocus build() => ReportsFocus.expense;

  void set(ReportsFocus focus) => state = focus;
}

/// Whether the breakdown groups by category, or by the account on the
/// other side of the transaction (the revenue account income came from, or
/// the merchant/expense account spending went to).
enum ReportsGroupMode { category, account }

final reportsGroupModeProvider =
    NotifierProvider<ReportsGroupModeNotifier, ReportsGroupMode>(
      ReportsGroupModeNotifier.new,
    );

class ReportsGroupModeNotifier extends Notifier<ReportsGroupMode> {
  @override
  ReportsGroupMode build() => ReportsGroupMode.category;

  void set(ReportsGroupMode mode) => state = mode;
}

class ReportEntry {
  const ReportEntry({
    required this.label,
    required this.amount,
    required this.currencyCode,
  });

  final String label;
  final double amount;
  final String currencyCode;
}

/// Marks a [ReportEntry] as the synthetic "no category" bucket rather than
/// a real category — callers (e.g. double-tap navigation) key off this
/// instead of a hardcoded string.
const uncategorizedLabel = 'Uncategorized';

/// Firefly's `.../category` insight endpoints only report categories that
/// actually have a matching transaction — spending/income with no category
/// at all is silently missing, rather than showing up as a zero or a
/// dedicated group. This fetches both in parallel and folds the no-category
/// total in as an "Uncategorized" entry (re-sorted into place), so the
/// breakdown always accounts for the full total.
Future<List<ReportEntry>> _categoryEntriesWithUncategorized({
  required Future<Response<BuiltList<InsightGroupEntry>>> grouped,
  required Future<Response<BuiltList<InsightTotalEntry>>> uncategorized,
}) async {
  final (groupedResponse, uncategorizedResponse) = await (
    grouped,
    uncategorized,
  ).wait;
  final entries = _toEntries(groupedResponse.data?.toList() ?? []);
  final noCategory = uncategorizedResponse.data?.toList() ?? const [];
  for (final entry in noCategory) {
    final amount = (entry.differenceFloat ?? 0).abs();
    if (amount == 0) continue;
    entries.add(
      ReportEntry(
        label: uncategorizedLabel,
        amount: amount,
        currencyCode: entry.currencyCode ?? '',
      ),
    );
  }
  entries.sort((a, b) => b.amount.compareTo(a.amount));
  return entries;
}

final expenseByCategoryProvider = FutureProvider.autoDispose<List<ReportEntry>>(
  (ref) async {
    ref.watch(ledgerRevisionProvider);
    final range = ref.watch(reportPeriodProvider).range();
    final api = ref.watch(insightApiProvider);
    try {
      return await _categoryEntriesWithUncategorized(
        grouped: api.insightExpenseCategory(
          start: range.start.toDate(),
          end: range.end.toDate(),
        ),
        uncategorized: api.insightExpenseNoCategory(
          start: range.start.toDate(),
          end: range.end.toDate(),
        ),
      );
    } on DioException catch (e) {
      throw FireflyException.fromDioException(e);
    }
  },
);

final expenseByTagProvider = FutureProvider.autoDispose<List<ReportEntry>>((
  ref,
) async {
  ref.watch(ledgerRevisionProvider);
  final range = ref.watch(reportPeriodProvider).range();
  try {
    final response = await ref
        .watch(insightApiProvider)
        .insightExpenseTag(
          start: range.start.toDate(),
          end: range.end.toDate(),
        );
    return _toEntries(response.data?.toList() ?? []);
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});

/// Income grouped by category — the breakdown section's income+category
/// view. See [_categoryEntriesWithUncategorized] for why the no-category
/// total is fetched and folded in separately.
final incomeByCategoryProvider = FutureProvider.autoDispose<List<ReportEntry>>((
  ref,
) async {
  ref.watch(ledgerRevisionProvider);
  final range = ref.watch(reportPeriodProvider).range();
  final api = ref.watch(insightApiProvider);
  try {
    return await _categoryEntriesWithUncategorized(
      grouped: api.insightIncomeCategory(
        start: range.start.toDate(),
        end: range.end.toDate(),
      ),
      uncategorized: api.insightIncomeNoCategory(
        start: range.start.toDate(),
        end: range.end.toDate(),
      ),
    );
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});

/// Income grouped by revenue (source) account — the breakdown section's
/// income+account view.
final incomeBySourceProvider = FutureProvider.autoDispose<List<ReportEntry>>((
  ref,
) async {
  ref.watch(ledgerRevisionProvider);
  final range = ref.watch(reportPeriodProvider).range();
  try {
    final response = await ref
        .watch(insightApiProvider)
        .insightIncomeRevenue(
          start: range.start.toDate(),
          end: range.end.toDate(),
        );
    return _toEntries(response.data?.toList() ?? []);
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});

/// Expense grouped by the "expense account" on the other side of the
/// withdrawal — Firefly's term for the merchant/payee — the breakdown
/// section's expense+account view.
final expenseByMerchantProvider = FutureProvider.autoDispose<List<ReportEntry>>(
  (ref) async {
    ref.watch(ledgerRevisionProvider);
    final range = ref.watch(reportPeriodProvider).range();
    try {
      final response = await ref
          .watch(insightApiProvider)
          .insightExpenseExpense(
            start: range.start.toDate(),
            end: range.end.toDate(),
          );
      return _toEntries(response.data?.toList() ?? []);
    } on DioException catch (e) {
      throw FireflyException.fromDioException(e);
    }
  },
);

List<ReportEntry> _toEntries(List<InsightGroupEntry> raw) {
  final entries =
      raw
          .where((e) => (e.differenceFloat ?? 0) != 0)
          .map(
            (e) => ReportEntry(
              label: (e.name == null || e.name!.isEmpty)
                  ? uncategorizedLabel
                  : e.name!,
              amount: (e.differenceFloat ?? 0).abs(),
              currencyCode: e.currencyCode ?? '',
            ),
          )
          .toList()
        ..sort((a, b) => b.amount.compareTo(a.amount));
  return entries;
}

class IncomeExpenseSummary {
  const IncomeExpenseSummary({
    required this.income,
    required this.expense,
    required this.currencyCode,
  });

  final double income;
  final double expense;
  final String currencyCode;

  double get net => income - expense;
}

final incomeExpenseSummaryProvider =
    FutureProvider.autoDispose<IncomeExpenseSummary>((ref) async {
      ref.watch(ledgerRevisionProvider);
      final range = ref.watch(reportPeriodProvider).range();
      final api = ref.watch(insightApiProvider);
      try {
        final results = await Future.wait([
          api.insightIncomeTotal(
            start: range.start.toDate(),
            end: range.end.toDate(),
          ),
          api.insightExpenseTotal(
            start: range.start.toDate(),
            end: range.end.toDate(),
          ),
        ]);
        double income = 0;
        double expense = 0;
        String currency = '';
        for (final e in results[0].data ?? const <InsightTotalEntry>[]) {
          income += (e.differenceFloat ?? 0).abs();
          if (e.currencyCode != null) currency = e.currencyCode!;
        }
        for (final e in results[1].data ?? const <InsightTotalEntry>[]) {
          expense += (e.differenceFloat ?? 0).abs();
          if (e.currencyCode != null) currency = e.currencyCode!;
        }
        return IncomeExpenseSummary(
          income: income,
          expense: expense,
          currencyCode: currency,
        );
      } on DioException catch (e) {
        throw FireflyException.fromDioException(e);
      }
    });

/// Aggregate net worth (summed across every asset account) for each day in
/// [reportPeriodProvider]'s selected range. Reuses the raw-Dio
/// `/v1/chart/account/overview` pattern from `accountBalanceHistoryProvider`
/// (see its doc comment for why this bypasses the generated client method),
/// but sums every asset account's series instead of picking out one.
final netWorthTrendProvider = FutureProvider.autoDispose<List<BalancePoint>>((
  ref,
) async {
  ref.watch(ledgerRevisionProvider);
  final client = ref.watch(fireflyApiClientProvider);
  final range = ref.watch(reportPeriodProvider).range();
  try {
    final datasets = await fetchAccountOverviewDatasets(client.dio, range);
    final totals = <DateTime, double>{};
    for (final dataset in datasets) {
      for (final entry in parseAccountOverviewEntries(dataset)) {
        totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
      }
    }
    final points = [
      for (final entry in totals.entries) BalancePoint(entry.key, entry.value),
    ]..sort((a, b) => a.date.compareTo(b.date));
    return points;
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});
