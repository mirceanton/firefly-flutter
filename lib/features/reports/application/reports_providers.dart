import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../accounts/domain/balance_point.dart';

enum ReportPeriod {
  lastDay('Last day'),
  last7Days('Last 7 days'),
  weekToDate('Week to date'),
  last30Days('Last 30 days'),
  monthToDate('Month to date'),
  last365Days('Last 365 days'),
  yearToDate('Year to date');

  const ReportPeriod(this.label);

  final String label;

  DateTimeRange range() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    switch (this) {
      case ReportPeriod.lastDay:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 1)),
          end: today,
        );
      case ReportPeriod.last7Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 7)),
          end: today,
        );
      case ReportPeriod.weekToDate:
        final monday = today.subtract(Duration(days: today.weekday - 1));
        return DateTimeRange(start: monday, end: today);
      case ReportPeriod.last30Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 30)),
          end: today,
        );
      case ReportPeriod.monthToDate:
        return DateTimeRange(
          start: DateTime(today.year, today.month, 1),
          end: today,
        );
      case ReportPeriod.last365Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 365)),
          end: today,
        );
      case ReportPeriod.yearToDate:
        return DateTimeRange(start: DateTime(today.year, 1, 1), end: today);
    }
  }
}

final reportPeriodProvider =
    NotifierProvider<ReportPeriodNotifier, ReportPeriod>(
      ReportPeriodNotifier.new,
    );

class ReportPeriodNotifier extends Notifier<ReportPeriod> {
  @override
  ReportPeriod build() => ReportPeriod.monthToDate;

  void set(ReportPeriod period) => state = period;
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

/// Aggregate net worth (summed across every asset account) for each of the
/// trailing 365 days — the balance trend card, which is intentionally not
/// filtered by [reportPeriodProvider]. Reuses the raw-Dio
/// `/v1/chart/account/overview` pattern from `accountBalanceHistoryProvider`
/// (see its doc comment for why this bypasses the generated client method),
/// but sums every asset account's series instead of picking out one.
final netWorthTrendProvider = FutureProvider.autoDispose<List<BalancePoint>>((
  ref,
) async {
  final client = ref.watch(fireflyApiClientProvider);
  final end = DateTime.now();
  final start = end.subtract(const Duration(days: 365));
  try {
    final response = await client.dio.get<List<dynamic>>(
      '/v1/chart/account/overview',
      queryParameters: {
        'start': start.toDate().toString(),
        'end': end.toDate().toString(),
        'preselected': 'assets',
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
