import 'package:flutter/material.dart';

/// A selectable relative time window (Reports' period dropdown, Account
/// detail's balance-history/transactions filter, ...).
enum DatePeriod {
  lastDay('Last day'),
  last7Days('Last 7 days'),
  weekToDate('Week to date'),
  last30Days('Last 30 days'),
  monthToDate('Month to date'),
  last365Days('Last 365 days'),
  yearToDate('Year to date');

  const DatePeriod(this.label);

  final String label;

  DateTimeRange range() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    switch (this) {
      case DatePeriod.lastDay:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 1)),
          end: today,
        );
      case DatePeriod.last7Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 7)),
          end: today,
        );
      case DatePeriod.weekToDate:
        final monday = today.subtract(Duration(days: today.weekday - 1));
        return DateTimeRange(start: monday, end: today);
      case DatePeriod.last30Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 30)),
          end: today,
        );
      case DatePeriod.monthToDate:
        return DateTimeRange(
          start: DateTime(today.year, today.month, 1),
          end: today,
        );
      case DatePeriod.last365Days:
        return DateTimeRange(
          start: today.subtract(const Duration(days: 365)),
          end: today,
        );
      case DatePeriod.yearToDate:
        return DateTimeRange(start: DateTime(today.year, 1, 1), end: today);
    }
  }
}
