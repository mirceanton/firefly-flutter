import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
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

final expenseByCategoryProvider = FutureProvider.autoDispose<List<ReportEntry>>(
  (ref) async {
    final range = ref.watch(reportPeriodProvider).range();
    try {
      final response = await ref
          .watch(insightApiProvider)
          .insightExpenseCategory(
            start: range.start.toDate(),
            end: range.end.toDate(),
          );
      return _toEntries(response.data?.toList() ?? []);
    } on DioException catch (e) {
      throw FireflyException.fromDioException(e);
    }
  },
);

final expenseByTagProvider = FutureProvider.autoDispose<List<ReportEntry>>((
  ref,
) async {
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

/// Income grouped by revenue (source) account — the Sankey diagram's left
/// column.
final incomeBySourceProvider = FutureProvider.autoDispose<List<ReportEntry>>((
  ref,
) async {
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

List<ReportEntry> _toEntries(List<InsightGroupEntry> raw) {
  final entries =
      raw
          .where((e) => (e.differenceFloat ?? 0) != 0)
          .map(
            (e) => ReportEntry(
              label: (e.name == null || e.name!.isEmpty)
                  ? 'Uncategorized'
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
  final client = ref.watch(fireflyApiClientProvider);
  final range = ref.watch(reportPeriodProvider).range();
  try {
    final response = await client.dio.get<List<dynamic>>(
      '/v1/chart/account/overview',
      queryParameters: {
        'start': range.start.toDate().toString(),
        'end': range.end.toDate().toString(),
        'preselected': 'assets',
        // Without this Firefly picks a bucket size itself (often ~1M for
        // anything over a few weeks), which can collapse a short selected
        // range down to 0-1 points. Forcing daily buckets keeps the trend
        // meaningful across every period option, short or long.
        'period': '1D',
      },
      options: Options(
        extra: {
          'secure': [
            {'type': 'http', 'scheme': 'bearer', 'name': 'local_bearer_auth'},
          ],
        },
      ),
    );
    final datasets = (response.data ?? const []).cast<Map<String, dynamic>>();
    final totals = <String, double>{};
    for (final dataset in datasets) {
      final entries = dataset['entries'];
      if (entries is! Map) continue;
      for (final entry in entries.entries) {
        final key = entry.key as String;
        final value = double.tryParse(entry.value.toString()) ?? 0;
        totals[key] = (totals[key] ?? 0) + value;
      }
    }
    final points = [
      for (final entry in totals.entries)
        BalancePoint(DateTime.parse(entry.key), entry.value),
    ]..sort((a, b) => a.date.compareTo(b.date));
    return points;
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});
