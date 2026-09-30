import 'package:material_ui/material_ui.dart';

import '../theme/design_tokens.dart';
import '../theme/firefly_colors.dart';

class AppSegment<T> {
  const AppSegment({required this.value, required this.label, this.icon});

  final T value;
  final String label;
  final IconData? icon;
}

/// Full-width, equal-share segmented control used in place of Material's
/// underlined [TabBar] / pill [SegmentedButton] — Broadsheet doesn't use
/// either. Active segment gets a solid accent fill; inactive segments sit
/// flat within a single divider-bordered container.
class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onChanged,
  });

  final List<AppSegment<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        border: Border.all(color: colors.divider),
        borderRadius: AppRadius.mediumBorder,
      ),
      child: Row(
        children: [
          for (final segment in segments)
            Expanded(
              child: _SegmentButton<T>(
                segment: segment,
                active: segment.value == selected,
                onTap: () => onChanged(segment.value),
              ),
            ),
        ],
      ),
    );
  }
}

class _SegmentButton<T> extends StatelessWidget {
  const _SegmentButton({
    required this.segment,
    required this.active,
    required this.onTap,
  });

  final AppSegment<T> segment;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final onAccent = Theme.of(context).colorScheme.onPrimary;
    final fg = active ? onAccent : colors.text.withValues(alpha: 0.65);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: AppRadius.smallBorder,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? colors.accent : Colors.transparent,
            borderRadius: AppRadius.smallBorder,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (segment.icon != null) ...[
                Icon(segment.icon, size: 16, color: fg),
                const SizedBox(width: 6),
              ],
              Text(
                segment.label,
                style: TextStyle(fontWeight: FontWeight.w600, color: fg),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
