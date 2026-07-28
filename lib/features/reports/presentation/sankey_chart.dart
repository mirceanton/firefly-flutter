import 'package:flutter/material.dart';

import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../application/reports_providers.dart';

/// "Income → spending" Sankey: income sources on the left flow into a single
/// trunk bar, then fan out right into expense categories plus a "Savings"
/// node (this period's income minus expense, clamped to >= 0). There's no
/// Sankey package already in use in this codebase, so this paints the node
/// bars and cubic-Bézier ribbons directly.
class SankeyChart extends StatelessWidget {
  const SankeyChart({
    super.key,
    required this.incomeSources,
    required this.expenseCategories,
    required this.savings,
    required this.currencyCode,
  });

  final List<ReportEntry> incomeSources;
  final List<ReportEntry> expenseCategories;
  final double savings;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final totalIncome = incomeSources.fold<double>(0, (s, e) => s + e.amount);
    if (totalIncome <= 0) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text(
            'No income in this period.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      );
    }
    final height = (incomeSources.length + expenseCategories.length + 1) * 30.0;
    return SizedBox(
      height: height.clamp(180, 420),
      child: CustomPaint(
        painter: _SankeyPainter(
          incomeSources: incomeSources,
          expenseCategories: expenseCategories,
          savings: savings,
          currencyCode: currencyCode,
          colors: colors,
          textStyle: Theme.of(context).textTheme.bodySmall!,
        ),
        child: Container(),
      ),
    );
  }
}

class _StackSegment {
  const _StackSegment(
    this.top,
    this.height,
    this.label,
    this.amount,
    this.color,
  );

  final double top;
  final double height;
  final String label;
  final double amount;
  final Color color;
}

class _SankeyPainter extends CustomPainter {
  _SankeyPainter({
    required this.incomeSources,
    required this.expenseCategories,
    required this.savings,
    required this.currencyCode,
    required this.colors,
    required this.textStyle,
  });

  final List<ReportEntry> incomeSources;
  final List<ReportEntry> expenseCategories;
  final double savings;
  final String currencyCode;
  final FireflyColors colors;
  final TextStyle textStyle;

  static const _leftLabelWidth = 96.0;
  static const _rightLabelWidth = 112.0;
  static const _nodeThickness = 8.0;
  static const _trunkThickness = 14.0;
  static const _gap = 4.0;

  @override
  void paint(Canvas canvas, Size size) {
    final leftNodeX = _leftLabelWidth;
    final leftNodeRight = leftNodeX + _nodeThickness;
    final rightNodeRight = size.width - _rightLabelWidth;
    final rightNodeX = rightNodeRight - _nodeThickness;
    final trunkX =
        leftNodeRight + (rightNodeX - leftNodeRight - _trunkThickness) / 2;
    final trunkRight = trunkX + _trunkThickness;

    final leftSegments = _stack(
      incomeSources.map((e) => e.amount).toList(),
      incomeSources.map((e) => e.label).toList(),
      List.filled(incomeSources.length, colors.income),
      size.height,
    );
    final rightValues = [
      ...expenseCategories.map((e) => e.amount),
      if (savings > 0) savings,
    ];
    final rightLabels = [
      ...expenseCategories.map((e) => e.label),
      if (savings > 0) 'Savings',
    ];
    final rightColors = [
      for (var i = 0; i < expenseCategories.length; i++)
        colors.categoryPalette[i % colors.categoryPalette.length],
      if (savings > 0) colors.transfer,
    ];
    final rightSegments = _stack(
      rightValues,
      rightLabels,
      rightColors,
      size.height,
    );

    final leftCumFrac = _cumulativeFractions(
      incomeSources.map((e) => e.amount).toList(),
    );
    final rightCumFrac = _cumulativeFractions(rightValues);

    // Trunk bar.
    canvas.drawRect(
      Rect.fromLTWH(trunkX, 0, _trunkThickness, size.height),
      Paint()..color = colors.text,
    );

    // Left nodes + ribbons into the trunk.
    var lastLeftLabelBottom = -1000.0;
    for (var i = 0; i < leftSegments.length; i++) {
      final seg = leftSegments[i];
      canvas.drawRect(
        Rect.fromLTWH(leftNodeX, seg.top, _nodeThickness, seg.height),
        Paint()..color = seg.color,
      );
      _drawRibbon(
        canvas,
        leftNodeRight,
        seg.top,
        seg.top + seg.height,
        trunkX,
        leftCumFrac[i] * size.height,
        leftCumFrac[i + 1] * size.height,
        seg.color.withValues(alpha: 0.25),
      );
      lastLeftLabelBottom = _drawLabel(
        canvas,
        seg,
        currencyCode,
        align: TextAlign.right,
        rightEdge: leftNodeX - 6,
        width: _leftLabelWidth - 6,
        minTop: lastLeftLabelBottom,
      );
    }

    // Right nodes + ribbons out of the trunk.
    var lastRightLabelBottom = -1000.0;
    for (var i = 0; i < rightSegments.length; i++) {
      final seg = rightSegments[i];
      canvas.drawRect(
        Rect.fromLTWH(rightNodeX, seg.top, _nodeThickness, seg.height),
        Paint()..color = seg.color,
      );
      _drawRibbon(
        canvas,
        trunkRight,
        rightCumFrac[i] * size.height,
        rightCumFrac[i + 1] * size.height,
        rightNodeX,
        seg.top,
        seg.top + seg.height,
        seg.color.withValues(alpha: 0.25),
      );
      lastRightLabelBottom = _drawLabel(
        canvas,
        seg,
        currencyCode,
        align: TextAlign.left,
        rightEdge: rightNodeRight + 6,
        width: _rightLabelWidth - 6,
        minTop: lastRightLabelBottom,
      );
    }
  }

  List<_StackSegment> _stack(
    List<double> values,
    List<String> labels,
    List<Color> colorsList,
    double height,
  ) {
    final total = values.fold<double>(0, (s, v) => s + v);
    if (total <= 0 || values.isEmpty) return const [];
    final totalGap = _gap * (values.length - 1).clamp(0, values.length);
    final usable = (height - totalGap).clamp(0, height);
    var y = 0.0;
    final segments = <_StackSegment>[];
    for (var i = 0; i < values.length; i++) {
      final h = (values[i] / total) * usable;
      segments.add(_StackSegment(y, h, labels[i], values[i], colorsList[i]));
      y += h + _gap;
    }
    return segments;
  }

  List<double> _cumulativeFractions(List<double> values) {
    final total = values.fold<double>(0, (s, v) => s + v);
    final fractions = <double>[0];
    var running = 0.0;
    for (final v in values) {
      running += v;
      fractions.add(total <= 0 ? 0 : running / total);
    }
    return fractions;
  }

  void _drawRibbon(
    Canvas canvas,
    double x1,
    double y1Top,
    double y1Bottom,
    double x2,
    double y2Top,
    double y2Bottom,
    Color color,
  ) {
    final midX = (x1 + x2) / 2;
    final path = Path()
      ..moveTo(x1, y1Top)
      ..cubicTo(midX, y1Top, midX, y2Top, x2, y2Top)
      ..lineTo(x2, y2Bottom)
      ..cubicTo(midX, y2Bottom, midX, y1Bottom, x1, y1Bottom)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  /// Paints a label for [seg] if there's room (both within its own segment
  /// height and clear of the previously painted label on the same side, so
  /// dense stacks of thin segments skip labels rather than overlapping
  /// them). Returns the bottom Y of whatever was painted (or [minTop]
  /// unchanged if nothing was) so the caller can thread it into the next
  /// call as the new collision floor.
  double _drawLabel(
    Canvas canvas,
    _StackSegment seg,
    String currencyCode, {
    required TextAlign align,
    required double rightEdge,
    required double width,
    required double minTop,
  }) {
    if (seg.height < 12) return minTop;
    final showAmount = seg.height >= 30;
    final money = Money(seg.amount, currencyCode).format();
    final span = showAmount
        ? TextSpan(
            text: '${seg.label}\n',
            style: textStyle.copyWith(fontWeight: FontWeight.w600),
            children: [TextSpan(text: money, style: textStyle)],
          )
        : TextSpan(
            text: seg.label,
            style: textStyle.copyWith(fontWeight: FontWeight.w600),
          );
    final painter = TextPainter(
      text: span,
      textAlign: align,
      textDirection: TextDirection.ltr,
      maxLines: showAmount ? 2 : 1,
      ellipsis: '…',
    )..layout(maxWidth: width);
    final dx = align == TextAlign.left ? rightEdge : rightEdge - painter.width;
    final dy = seg.top + seg.height / 2 - painter.height / 2;
    if (dy < minTop) return minTop;
    painter.paint(canvas, Offset(dx, dy));
    return dy + painter.height + 2;
  }

  @override
  bool shouldRepaint(covariant _SankeyPainter oldDelegate) {
    return oldDelegate.incomeSources != incomeSources ||
        oldDelegate.expenseCategories != expenseCategories ||
        oldDelegate.savings != savings;
  }
}
