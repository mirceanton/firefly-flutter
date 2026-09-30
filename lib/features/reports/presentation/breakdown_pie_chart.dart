import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../application/reports_providers.dart';

/// A donut chart of [entries] (slice size = amount), colored to match the
/// breakdown list below it 1:1 via [colorAt] — no in-slice labels, since
/// the list already carries label/amount/percentage. Shows the overall
/// total in the donut's center by default; tapping (or, on desktop,
/// hovering) a slice swaps that to the touched entry's name and share of
/// the total instead.
class BreakdownPieChart extends StatefulWidget {
  const BreakdownPieChart({
    super.key,
    required this.entries,
    required this.colorAt,
    required this.currencyCode,
  });

  final List<ReportEntry> entries;
  final Color Function(int index) colorAt;
  final String currencyCode;

  @override
  State<BreakdownPieChart> createState() => _BreakdownPieChartState();
}

class _BreakdownPieChartState extends State<BreakdownPieChart> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final total = widget.entries.fold<double>(0, (sum, e) => sum + e.amount);
    final touched = _touchedIndex >= 0 && _touchedIndex < widget.entries.length
        ? widget.entries[_touchedIndex]
        : null;

    return SizedBox(
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              pieTouchData: PieTouchData(
                touchCallback: (event, response) {
                  final index = response?.touchedSection?.touchedSectionIndex;
                  final next =
                      (event.isInterestedForInteractions &&
                          index != null &&
                          index >= 0)
                      ? index
                      : -1;
                  if (next != _touchedIndex) {
                    setState(() => _touchedIndex = next);
                  }
                },
              ),
              sections: [
                for (var i = 0; i < widget.entries.length; i++)
                  PieChartSectionData(
                    value: widget.entries[i].amount,
                    color: widget.colorAt(i),
                    showTitle: false,
                    radius: i == _touchedIndex ? 38 : 32,
                  ),
              ],
              sectionsSpace: 2,
              centerSpaceRadius: 54,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: touched == null
                ? Text(
                    Money(total, widget.currencyCode).format(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        touched.label,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        total == 0
                            ? '—'
                            : '${(touched.amount / total * 100).toStringAsFixed(1)}%',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.text.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
