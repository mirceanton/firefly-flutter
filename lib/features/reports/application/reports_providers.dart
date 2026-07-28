import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';

final reportDateRangeProvider =
    NotifierProvider<ReportDateRangeNotifier, DateTimeRange>(
      ReportDateRangeNotifier.new,
    );

class ReportDateRangeNotifier extends Notifier<DateTimeRange> {
  @override
  DateTimeRange build() {
    final now = DateTime.now();
    return DateTimeRange(
      start: DateTime(now.year, now.month),
      end: DateTime(now.year, now.month + 1, 0),
    );
  }

  void set(DateTimeRange range) => state = range;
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
    final range = ref.watch(reportDateRangeProvider);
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
  final range = ref.watch(reportDateRangeProvider);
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
      final range = ref.watch(reportDateRangeProvider);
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
