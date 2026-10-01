import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';

/// A pulsing placeholder shaped like [BreakdownPieChart] + a handful of
/// [_BreakdownRow]s — shown while a breakdown provider is on its first load
/// (no previous value to keep displaying), so switching between category
/// and account/merchant mode doesn't collapse the section to a spinner and
/// pop back to full height once data arrives.
class BreakdownSkeleton extends StatefulWidget {
  const BreakdownSkeleton({super.key});

  @override
  State<BreakdownSkeleton> createState() => _BreakdownSkeletonState();
}

class _BreakdownSkeletonState extends State<BreakdownSkeleton>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final opacity = 0.35 + (_controller.value * 0.35);
        return Opacity(opacity: opacity, child: child);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 180,
            child: Center(
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.surface2,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          for (var i = 0; i < 4; i++) const _SkeletonRow(),
        ],
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 6,
            height: 32,
            decoration: BoxDecoration(
              color: colors.surface2,
              borderRadius: AppRadius.smallBorder,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 14, width: 140, color: colors.surface2),
                const SizedBox(height: 8),
                Container(height: 4, color: colors.surface2),
                const SizedBox(height: 6),
                Container(height: 10, width: 80, color: colors.surface2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
