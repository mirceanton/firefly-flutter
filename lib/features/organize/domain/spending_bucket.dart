import 'package:firefly_api_client/firefly_api_client.dart';

import '../../../core/utils/date_period.dart';

enum SpendingBucket {
  day('Day'),
  week('Week'),
  month('Month');

  const SpendingBucket(this.label);

  final String label;
}

/// Whether bucketing [period]'s range by [bucket] would produce more than
/// one meaningful bar — e.g. bucketing "Week to date" by month would just
/// give one (partial) bar, so that combination is excluded.
bool isBucketAllowed(DatePeriod period, SpendingBucket bucket) {
  if (bucket == SpendingBucket.day) return true;
  final range = period.range();
  final days = range.end.difference(range.start).inDays;
  return switch (bucket) {
    SpendingBucket.day => true,
    SpendingBucket.week => days > 7,
    SpendingBucket.month => days > 31,
  };
}

/// One bar's worth of summed spending, covering [start] through [end]
/// (inclusive, local time).
class BucketPoint {
  const BucketPoint({
    required this.start,
    required this.end,
    required this.amount,
  });

  final DateTime start;
  final DateTime end;
  final double amount;
}

DateTime _bucketKey(DateTime local, SpendingBucket bucket) {
  final day = DateTime(local.year, local.month, local.day);
  switch (bucket) {
    case SpendingBucket.day:
      return day;
    case SpendingBucket.week:
      // Monday of that week.
      return day.subtract(Duration(days: day.weekday - 1));
    case SpendingBucket.month:
      return DateTime(local.year, local.month);
  }
}

DateTime _bucketEnd(DateTime key, SpendingBucket bucket) {
  switch (bucket) {
    case SpendingBucket.day:
      return key;
    case SpendingBucket.week:
      return key.add(const Duration(days: 6));
    case SpendingBucket.month:
      // Day 0 of next month == last day of this month.
      return DateTime(key.year, key.month + 1, 0);
  }
}

/// Sums the withdrawal splits matching [matches] into [bucket]-sized bars,
/// sorted chronologically. Only withdrawal splits count toward "spending" —
/// income/transfer splits in the same (possibly split) transaction group are
/// ignored, and only the splits [matches] actually identifies are summed
/// (a split-transaction group returned because *one* split matched the
/// category/tag filter may have sibling splits that don't).
List<BucketPoint> bucketWithdrawals({
  required List<TransactionRead> transactions,
  required SpendingBucket bucket,
  required bool Function(TransactionSplit split) matches,
}) {
  final sums = <DateTime, double>{};
  for (final transaction in transactions) {
    for (final split in transaction.attributes.transactions) {
      if (split.type != TransactionTypeProperty.withdrawal) continue;
      if (!matches(split)) continue;
      final key = _bucketKey(split.date.toLocal(), bucket);
      final amount = double.tryParse(split.amount)?.abs() ?? 0;
      sums[key] = (sums[key] ?? 0) + amount;
    }
  }
  final sortedKeys = sums.keys.toList()..sort();
  return [
    for (final key in sortedKeys)
      BucketPoint(start: key, end: _bucketEnd(key, bucket), amount: sums[key]!),
  ];
}
