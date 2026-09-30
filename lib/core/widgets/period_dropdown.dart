import 'package:material_ui/material_ui.dart';

import '../theme/design_tokens.dart';
import '../theme/firefly_colors.dart';
import '../utils/date_period.dart';

/// The small bordered dropdown used to pick a [DatePeriod] — Reports' header
/// and Account detail's app bar both use this.
class PeriodDropdown extends StatelessWidget {
  const PeriodDropdown({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final DatePeriod selected;
  final ValueChanged<DatePeriod> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.divider),
        borderRadius: AppRadius.mediumBorder,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<DatePeriod>(
          value: selected,
          isDense: true,
          icon: Icon(
            Icons.expand_more,
            size: 18,
            color: colors.text.withValues(alpha: 0.6),
          ),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: colors.text,
            fontWeight: FontWeight.w600,
          ),
          items: [
            for (final p in DatePeriod.values)
              DropdownMenuItem(value: p, child: Text(p.label)),
          ],
          onChanged: (p) {
            if (p != null) onChanged(p);
          },
        ),
      ),
    );
  }
}
