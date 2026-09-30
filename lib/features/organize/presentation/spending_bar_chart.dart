import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../domain/spending_bucket.dart';

/// A vertical bar chart of [points] (one bar per bucket), with a tap tooltip
/// showing the bucket's date range and amount instead of always-on axis
/// labels — keeps the chart boxless/quiet by default while staying precise
/// on demand. Scrolls horizontally rather than cramming bars unreadably
/// thin when there are a lot of buckets (e.g. daily bars over a year).
class SpendingBarChart extends StatelessWidget {
  const SpendingBarChart({
    super.key,
    required this.points,
    required this.bucket,
    required this.currencyCode,
  });

  final List<BucketPoint> points;
  final SpendingBucket bucket;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    if (points.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text(
            'No spending in this period.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      );
    }

    final maxY = points.map((p) => p.amount).reduce((a, b) => a > b ? a : b);
    final barWidth = _barWidth(points.length);

    return LayoutBuilder(
      builder: (context, constraints) {
        final minWidth = points.length * (barWidth + 10) + 16;
        final chartWidth = minWidth > constraints.maxWidth
            ? minWidth
            : constraints.maxWidth;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: minWidth > constraints.maxWidth
              ? null
              : const NeverScrollableScrollPhysics(),
          child: SizedBox(
            width: chartWidth,
            height: 160,
            child: BarChart(
              // fl_chart keeps touch/hover state (e.g. which bar index was
              // last tapped) inside BarChart's own State across rebuilds of
              // "the same" widget. Switching bucket or period can shrink the
              // bar count out from under a still-active touch, which then
              // indexes past the new, shorter barGroups list. Keying on the
              // shape of the data forces a fresh element (and fresh
              // internal state) whenever that shape changes, instead of an
              // in-place update.
              key: ValueKey('${bucket.name}-${points.length}'),
              BarChartData(
                maxY: maxY <= 0 ? 1 : maxY * 1.15,
                alignment: BarChartAlignment.spaceAround,
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: const FlTitlesData(show: false),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => colors.surface2,
                    tooltipBorderRadius: AppRadius.mediumBorder,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final point = points[group.x.toInt()];
                      return BarTooltipItem(
                        '${_rangeLabel(point)}\n',
                        TextStyle(
                          color: colors.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                        children: [
                          TextSpan(
                            text: Money(point.amount, currencyCode).format(),
                            style: TextStyle(
                              color: colors.expense,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                barGroups: [
                  for (var i = 0; i < points.length; i++)
                    BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: points[i].amount,
                          color: colors.expense,
                          width: barWidth,
                          borderRadius: AppRadius.smallBorder,
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _rangeLabel(BucketPoint point) {
    switch (bucket) {
      case SpendingBucket.day:
        return DateFormat.yMMMd().format(point.start);
      case SpendingBucket.week:
        return '${DateFormat.MMMd().format(point.start)} – ${DateFormat.MMMd().format(point.end)}';
      case SpendingBucket.month:
        return DateFormat.yMMMM().format(point.start);
    }
  }

  double _barWidth(int count) {
    if (count <= 7) return 20;
    if (count <= 14) return 12;
    if (count <= 31) return 7;
    return 4;
  }
}
