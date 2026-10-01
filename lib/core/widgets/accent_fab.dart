import 'package:material_ui/material_ui.dart';

import '../theme/design_tokens.dart';
import '../theme/firefly_colors.dart';

/// A raised, accent-filled rounded-square button — Broadsheet's "Add"
/// affordance. Nothing pill-shaped or fully circular per the design tokens,
/// so this replaces Material's default circular FloatingActionButton
/// wherever the app needs one (the nav shell's center Add button, Account
/// detail's "add transaction" FAB, ...).
class AccentFab extends StatelessWidget {
  const AccentFab({
    super.key,
    required this.onTap,
    this.size = 56,
    this.icon = Icons.add,
  });

  final VoidCallback onTap;
  final double size;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final onAccent = Theme.of(context).colorScheme.onPrimary;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.accent,
        borderRadius: AppRadius.largeBorder,
        boxShadow: AppShadows.md(Theme.of(context).brightness),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadius.largeBorder,
          onTap: onTap,
          child: Icon(icon, color: onAccent, size: size * 0.46),
        ),
      ),
    );
  }
}
